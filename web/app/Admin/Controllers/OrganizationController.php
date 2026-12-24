<?php

namespace App\Admin\Controllers;

use App\Enums\ModerationStatus;
use App\Models\Organization;
use App\Models\AppUser;
use Encore\Admin\Controllers\AdminController;
use Encore\Admin\Form;
use Encore\Admin\Grid;
use Encore\Admin\Show;

/**
 * ONGs and shelters: registered by their owners in the app (then approved here) or by the admin.
 */
class OrganizationController extends AdminController
{
    private const T = 'custoamigo.common';

    protected function title()
    {
        return trans('custoamigo.resources.organizations.title');
    }

    protected function grid()
    {
        $grid = new Grid(new Organization());
        $grid->model()->withCount('animals')->orderByDesc('id');

        $grid->id('ID')->sortable();
        $grid->logo_path(trans(self::T.'.logo'))->image('/storage', 48, 48);
        $grid->name(trans(self::T.'.name'))->sortable();
        $grid->city(trans(self::T.'.city'));
        $grid->state(trans(self::T.'.state'));
        $grid->animals_count(trans('custoamigo.resources.animals.title'));
        $grid->status(trans(self::T.'.status'))->editable('select', ModerationStatus::options());
        $grid->verified_at(trans(self::T.'.verified'))->display(fn ($v) => $v ? '✔' : '');
        $grid->created_at(trans('admin.created_at'))->sortable();

        $grid->filter(function ($filter) {
            $filter->disableIdFilter();
            $filter->ilike('name', trans(self::T.'.name'));
            $filter->equal('status', trans(self::T.'.status'))->select(ModerationStatus::options());
            $filter->ilike('city', trans(self::T.'.city'));
            $filter->equal('state', trans(self::T.'.state'));
        });
        $grid->quickSearch('name', 'city');

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Organization::findOrFail($id));

        $show->id('ID');
        $show->logo_path(trans(self::T.'.logo'))->image('/storage');
        $show->name(trans(self::T.'.name'));
        $show->description(trans(self::T.'.description'));
        $show->document(trans(self::T.'.document'));
        $show->email(trans(self::T.'.email'));
        $show->phone(trans(self::T.'.phone'));
        $show->whatsapp(trans(self::T.'.whatsapp'));
        $show->pix_key(trans(self::T.'.pix_key'));
        $show->website(trans(self::T.'.website'));
        $show->instagram(trans(self::T.'.instagram'));
        $show->address(trans(self::T.'.address'));
        $show->city(trans(self::T.'.city'));
        $show->state(trans(self::T.'.state'));
        $show->status(trans(self::T.'.status'))->as(fn (?ModerationStatus $s) => $s?->label());
        $show->rejection_reason(trans(self::T.'.rejection_reason'));
        $show->verified_at(trans(self::T.'.verified'));
        $show->created_at(trans('admin.created_at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Organization());

        $form->select('user_id', trans(self::T.'.owner'))
            ->options(AppUser::where('type', 'organization')->pluck('email', 'id'))
            ->help(trans(self::T.'.owner_help'));
        $form->text('name', trans(self::T.'.name'))->rules('required|max:255');
        $form->textarea('description', trans(self::T.'.description'));
        $form->text('document', trans(self::T.'.document'))->rules('nullable|max:20');
        $form->email('email', trans(self::T.'.email'));
        $form->text('phone', trans(self::T.'.phone'));
        $form->text('whatsapp', trans(self::T.'.whatsapp'));
        $form->text('pix_key', trans(self::T.'.pix_key'));
        $form->url('website', trans(self::T.'.website'));
        $form->text('instagram', trans(self::T.'.instagram'));
        $form->text('address', trans(self::T.'.address'));
        $form->text('city', trans(self::T.'.city'));
        $form->text('state', trans(self::T.'.state'))->rules('nullable|size:2');
        $form->decimal('lat', trans(self::T.'.lat'));
        $form->decimal('lng', trans(self::T.'.lng'));
        $form->image('logo_path', trans(self::T.'.logo'))->disk('public')->move('organizations')->uniqueName()->rules('image');
        $form->select('status', trans(self::T.'.status'))->options(ModerationStatus::options())->default('approved')->rules('required');
        $form->textarea('rejection_reason', trans(self::T.'.rejection_reason'));
        $form->switch('verified', trans(self::T.'.verified'))->help(trans(self::T.'.verified_help'));

        $form->saving(function (Form $form) {
            // "Verified" is a switch in the form but a timestamp in the table.
            if ($form->verified !== null) {
                $form->model()->verified_at = $form->verified === 'on' ? ($form->model()->verified_at ?? now()) : null;
            }
        });
        $form->ignore(['verified']);

        return $form;
    }
}
