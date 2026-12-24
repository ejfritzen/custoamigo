<?php

namespace App\Admin\Controllers;

use App\Enums\UserType;
use App\Models\AppUser;
use Encore\Admin\Controllers\AdminController;
use Encore\Admin\Form;
use Encore\Admin\Grid;
use Encore\Admin\Layout\Content;
use Encore\Admin\Show;

/**
 * Moderation of the people who sign up in the app (adopters, organizations, clinics).
 * Users register themselves through the API, so there is no "create" here.
 */
class AppUserController extends AdminController
{
    private const T = 'custoamigo.resources.app_users';

    protected function title()
    {
        return trans(self::T.'.title');
    }

    public function create(Content $content)
    {
        abort(404);
    }

    public function store()
    {
        abort(404);
    }

    protected function grid()
    {
        $grid = new Grid(new AppUser());

        $grid->model()->orderByDesc('id');
        $grid->disableCreateButton();

        $grid->id('ID')->sortable();
        $grid->name(trans(self::T.'.columns.name'))->sortable();
        $grid->email(trans(self::T.'.columns.email'));
        $grid->type(trans(self::T.'.columns.type'))->using(UserType::options())->label();
        $grid->city(trans(self::T.'.columns.city'));
        $grid->state(trans(self::T.'.columns.state'));
        $grid->active(trans(self::T.'.columns.active'))->switch();
        $grid->created_at(trans('admin.created_at'))->sortable();

        $grid->filter(function ($filter) {
            $filter->disableIdFilter();
            $filter->equal('type', trans(self::T.'.filters.type'))->select(UserType::options());
            $filter->ilike('name', trans(self::T.'.filters.name'));
            $filter->ilike('email', trans(self::T.'.filters.email'));
            $filter->equal('active', trans(self::T.'.filters.active'))
                ->radio(['' => trans(self::T.'.options.all'), 1 => trans(self::T.'.options.yes'), 0 => trans(self::T.'.options.no')]);
        });

        $grid->quickSearch('name', 'email');

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(AppUser::findOrFail($id));

        $show->id('ID');
        $show->name(trans(self::T.'.columns.name'));
        $show->email(trans(self::T.'.columns.email'));
        $show->type(trans(self::T.'.columns.type'))->as(fn (?UserType $type) => $type?->label());
        $show->phone(trans(self::T.'.columns.phone'));
        $show->city(trans(self::T.'.columns.city'));
        $show->state(trans(self::T.'.columns.state'));
        $show->active(trans(self::T.'.columns.active'))
            ->using([1 => trans(self::T.'.options.yes'), 0 => trans(self::T.'.options.no')]);
        $show->accepted_terms_at(trans(self::T.'.columns.accepted_terms_at'));
        $show->created_at(trans('admin.created_at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new AppUser());

        $form->display('email', trans(self::T.'.columns.email'));
        $form->text('name', trans(self::T.'.columns.name'))->rules('required|max:255');
        $form->select('type', trans(self::T.'.columns.type'))->options(UserType::options())->rules('required');
        $form->mobile('phone', trans(self::T.'.columns.phone'))->options(['mask' => '99 99999-9999']);
        $form->text('city', trans(self::T.'.columns.city'));
        $form->text('state', trans(self::T.'.columns.state'))->rules('nullable|size:2');
        $form->switch('active', trans(self::T.'.columns.active'));

        return $form;
    }
}
