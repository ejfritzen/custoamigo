<?php

namespace App\Admin\Controllers;

use App\Admin\Actions\Passport\RegenerateClientSecret;
use App\Admin\Actions\Passport\RevokeClient;
use App\Http\Controllers\Controller;
use Encore\Admin\Facades\Admin;
use Encore\Admin\Grid;
use Encore\Admin\Layout\Content;
use Encore\Admin\Widgets\Box;
use Encore\Admin\Widgets\Form as WidgetForm;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Laravel\Passport\Client;
use Laravel\Passport\ClientRepository;

/**
 * Manage Laravel Passport OAuth clients (administrators only).
 */
class PassportClientController extends Controller
{
    const TYPES = ['password', 'client_credentials', 'personal_access', 'authorization_code'];

    public function __construct()
    {
        $this->middleware(function ($request, $next) {
            abort_unless(Admin::user() && Admin::user()->isAdministrator(), 403);

            return $next($request);
        });
    }

    public function index(Content $content)
    {
        return $content
            ->header(trans('passport.clients.title'))
            ->description(trans('admin.list'))
            ->body($this->grid());
    }

    public function create(Content $content)
    {
        return $content
            ->header(trans('passport.clients.title'))
            ->description(trans('admin.create'))
            ->body($this->form());
    }

    public function store(Request $request, Content $content, ClientRepository $clients)
    {
        $data = Validator::make($request->all(), [
            'name'      => 'required|string|max:255',
            'type'      => 'required|in:' . implode(',', self::TYPES),
            'provider'  => 'nullable|in:' . implode(',', array_keys(config('auth.providers'))),
            'redirect'  => 'required_if:type,authorization_code|nullable|url',
        ])->validate();

        $provider = $data['provider'] ?? null;
        $provider = $provider ?: null;

        switch ($data['type']) {
            case 'password':
                $client = $clients->createPasswordGrantClient($data['name'], $provider, (bool) $request->boolean('confidential'));
                break;
            case 'client_credentials':
                $client = $clients->createClientCredentialsGrantClient($data['name']);
                break;
            case 'personal_access':
                $client = $clients->createPersonalAccessGrantClient($data['name'], $provider);
                break;
            default:
                $client = $clients->createAuthorizationCodeGrantClient($data['name'], [$data['redirect']]);
        }

        $html = sprintf(
            '<p class="text-warning"><i class="fa fa-warning"></i> %s</p>'
            . '<table class="table table-bordered"><tbody>'
            . '<tr><th style="width:160px">%s</th><td><code style="user-select:all">%s</code></td></tr>'
            . '<tr><th>%s</th><td><code style="user-select:all">%s</code></td></tr>'
            . '</tbody></table><a class="btn btn-default" href="%s">%s</a>',
            e(trans('passport.messages.copy_now')),
            e(trans('passport.columns.client_id')),
            e($client->getKey()),
            e(trans('passport.columns.secret')),
            e($client->plainSecret ?: trans('passport.messages.public_client')),
            admin_url('passport/clients'),
            e(trans('admin.back'))
        );

        return $content
            ->header(trans('passport.clients.title'))
            ->description(trans('passport.messages.client_created'))
            ->body((new Box($client->name, $html))->style('success'));
    }

    protected function grid()
    {
        $grid = new Grid(new Client());
        $grid->model()->orderBy('created_at', 'desc');

        $grid->disableFilter();
        $grid->disableExport();
        $grid->disableRowSelector();
        $grid->setActionClass(Grid\Displayers\DropdownActions::class);
        $grid->actions(function (Grid\Displayers\DropdownActions $actions) {
            $actions->disableView();
            $actions->disableEdit();
            $actions->disableDelete();
            if (!$actions->row->revoked) {
                $actions->add(new RegenerateClientSecret());
                $actions->add(new RevokeClient());
            }
        });

        $grid->column('id', trans('passport.columns.client_id'));
        $grid->column('name', trans('passport.columns.name'));
        $grid->column('grant_types', trans('passport.columns.type'))->display(function ($types) {
            return collect($types ?? [])->reject(fn ($t) => $t === 'refresh_token')->implode(', ');
        })->label('info');
        $grid->column('provider', trans('passport.columns.provider'));
        $grid->column('redirect_uris', trans('passport.columns.redirect'))->display(function ($uris) {
            return collect($uris ?? [])->implode('<br>');
        });
        $grid->column('revoked', trans('passport.columns.revoked'))->bool();
        $grid->column('created_at', trans('admin.created_at'));

        return $grid;
    }

    protected function form()
    {
        $form = new WidgetForm();
        $form->action(admin_url('passport/clients'));
        $form->method('POST');

        $form->text('name', trans('passport.columns.name'))->rules('required');
        $form->select('type', trans('passport.columns.type'))
            ->options(collect(self::TYPES)->mapWithKeys(fn ($t) => [$t => trans("passport.types.$t")])->all())
            ->default('password')
            ->rules('required');
        $form->select('provider', trans('passport.columns.provider'))
            ->options(array_combine(array_keys(config('auth.providers')), array_keys(config('auth.providers'))))
            ->default('users')
            ->help(trans('passport.help.provider'));
        $form->url('redirect', trans('passport.columns.redirect'))->help(trans('passport.help.redirect'));
        $form->switch('confidential', trans('passport.columns.confidential'))->help(trans('passport.help.confidential'));

        return new Box(trans('admin.create'), $form->render());
    }
}
