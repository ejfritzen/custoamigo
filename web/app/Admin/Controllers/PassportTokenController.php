<?php

namespace App\Admin\Controllers;

use App\Admin\Actions\Passport\RevokeToken;
use App\Http\Controllers\Controller;
use App\Models\User;
use Encore\Admin\Facades\Admin;
use Encore\Admin\Grid;
use Encore\Admin\Layout\Content;
use Encore\Admin\Widgets\Box;
use Encore\Admin\Widgets\Form as WidgetForm;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Laravel\Passport\Token;
use RuntimeException;

/**
 * List/revoke Laravel Passport access tokens and create personal access tokens (administrators only).
 */
class PassportTokenController extends Controller
{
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
            ->header(trans('passport.tokens.title'))
            ->description(trans('admin.list'))
            ->body($this->grid());
    }

    public function create(Content $content)
    {
        return $content
            ->header(trans('passport.tokens.title'))
            ->description(trans('passport.tokens.new_personal'))
            ->body($this->form());
    }

    public function store(Request $request, Content $content)
    {
        $data = Validator::make($request->all(), [
            'user_id' => 'required|exists:admin_users,id',
            'name'    => 'required|string|max:255',
        ])->validate();

        try {
            $result = User::findOrFail($data['user_id'])->createToken($data['name']);
        } catch (RuntimeException $e) {
            // Passport throws when there is no personal access client for the user provider.
            admin_toastr(trans('passport.messages.no_personal_client'), 'error');

            return back()->withInput();
        }

        $html = sprintf(
            '<p class="text-warning"><i class="fa fa-warning"></i> %s</p>'
            . '<textarea class="form-control" rows="6" readonly onclick="this.select()">%s</textarea>'
            . '<p style="margin-top:10px"><a class="btn btn-default" href="%s">%s</a></p>',
            e(trans('passport.messages.copy_now')),
            e($result->accessToken),
            admin_url('passport/tokens'),
            e(trans('admin.back'))
        );

        return $content
            ->header(trans('passport.tokens.title'))
            ->description(trans('passport.messages.token_created'))
            ->body((new Box($data['name'], $html))->style('success'));
    }

    protected function grid()
    {
        $grid = new Grid(new Token());
        $grid->model()->with('client')->orderBy('created_at', 'desc');

        $grid->disableExport();
        $grid->disableRowSelector();
        $grid->disableCreateButton();
        $grid->tools(function (Grid\Tools $tools) {
            $tools->append(sprintf(
                '<a href="%s" class="btn btn-sm btn-success"><i class="fa fa-plus"></i>&nbsp;&nbsp;%s</a>',
                admin_url('passport/tokens/create'),
                e(trans('passport.tokens.new_personal'))
            ));
        });
        $grid->setActionClass(Grid\Displayers\DropdownActions::class);
        $grid->actions(function (Grid\Displayers\DropdownActions $actions) {
            $actions->disableView();
            $actions->disableEdit();
            $actions->disableDelete();
            if (!$actions->row->revoked) {
                $actions->add(new RevokeToken());
            }
        });

        $grid->filter(function (Grid\Filter $filter) {
            $filter->disableIdFilter();
            $filter->equal('user_id', trans('passport.columns.user'))
                ->select(User::orderBy('username')->pluck('username', 'id')->all());
            $filter->equal('revoked', trans('passport.columns.revoked'))
                ->select([0 => trans('admin.no'), 1 => trans('admin.yes')]);
        });

        $users = User::pluck('username', 'id');

        $grid->column('id', trans('passport.columns.token_id'))->display(fn ($id) => substr($id, 0, 12) . '…');
        $grid->column('name', trans('passport.columns.name'));
        $grid->column('user_id', trans('passport.columns.user'))->display(fn ($id) => $users[$id] ?? $id);
        $grid->column('client.name', trans('passport.columns.client'));
        $grid->column('scopes', trans('passport.columns.scopes'))->display(fn ($s) => collect($s ?? [])->implode(', '));
        $grid->column('revoked', trans('passport.columns.revoked'))->bool();
        $grid->column('expires_at', trans('passport.columns.expires_at'));
        $grid->column('created_at', trans('admin.created_at'));

        return $grid;
    }

    protected function form()
    {
        $form = new WidgetForm();
        $form->action(admin_url('passport/tokens'));
        $form->method('POST');

        $form->select('user_id', trans('passport.columns.user'))
            ->options(User::orderBy('username')->pluck('username', 'id')->all())
            ->rules('required');
        $form->text('name', trans('passport.columns.name'))
            ->rules('required')
            ->help(trans('passport.help.token_name'));

        return new Box(trans('passport.tokens.new_personal'), $form->render());
    }
}
