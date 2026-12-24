<?php

namespace App\Admin\Controllers;

use App\Enums\ModerationStatus;
use App\Models\Clinic;
use App\Models\AppUser;
use Encore\Admin\Controllers\AdminController;
use Encore\Admin\Form;
use Encore\Admin\Grid;
use Encore\Admin\Show;

class ClinicController extends AdminController
{
    private const T = 'custoamigo.common';

    protected function title()
    {
        return trans('custoamigo.resources.clinics.title');
    }

    protected function grid()
    {
        $grid = new Grid(new Clinic());
        $grid->model()->orderByDesc('id');

        $grid->id('ID')->sortable();
        $grid->logo_path(trans(self::T.'.logo'))->image('/storage', 48, 48);
        $grid->name(trans(self::T.'.name'))->sortable();
        $grid->city(trans(self::T.'.city'));
        $grid->state(trans(self::T.'.state'));
        $grid->phone(trans(self::T.'.phone'));
        $grid->emergency_24h(trans(self::T.'.emergency_24h'))->bool();
        $grid->social_price(trans(self::T.'.social_price'))->bool();
        $grid->status(trans(self::T.'.status'))->editable('select', ModerationStatus::options());
        $grid->created_at(trans('admin.created_at'))->sortable();

        $grid->filter(function ($filter) {
            $filter->disableIdFilter();
            $filter->ilike('name', trans(self::T.'.name'));
            $filter->equal('status', trans(self::T.'.status'))->select(ModerationStatus::options());
            $filter->ilike('city', trans(self::T.'.city'));
            $filter->equal('state', trans(self::T.'.state'));
            $filter->equal('emergency_24h', trans(self::T.'.emergency_24h'))->radio(['' => '–', 1 => '✔', 0 => '✘']);
            $filter->equal('social_price', trans(self::T.'.social_price'))->radio(['' => '–', 1 => '✔', 0 => '✘']);
        });
        $grid->quickSearch('name', 'city');

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Clinic::findOrFail($id));

        $show->id('ID');
        $show->logo_path(trans(self::T.'.logo'))->image('/storage');
        $show->name(trans(self::T.'.name'));
        $show->description(trans(self::T.'.description'));
        $show->document(trans(self::T.'.document'));
        $show->crmv(trans(self::T.'.crmv'));
        $show->phone(trans(self::T.'.phone'));
        $show->whatsapp(trans(self::T.'.whatsapp'));
        $show->email(trans(self::T.'.email'));
        $show->address(trans(self::T.'.address'));
        $show->city(trans(self::T.'.city'));
        $show->state(trans(self::T.'.state'));
        $show->opening_hours(trans(self::T.'.opening_hours'));
        $show->services(trans(self::T.'.services'));
        $show->emergency_24h(trans(self::T.'.emergency_24h'))->as(fn ($v) => $v ? '✔' : '✘');
        $show->social_price(trans(self::T.'.social_price'))->as(fn ($v) => $v ? '✔' : '✘');
        $show->status(trans(self::T.'.status'))->as(fn (?ModerationStatus $s) => $s?->label());
        $show->rejection_reason(trans(self::T.'.rejection_reason'));
        $show->created_at(trans('admin.created_at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Clinic());

        $form->select('user_id', trans(self::T.'.owner'))
            ->options(AppUser::where('type', 'clinic')->pluck('email', 'id'))
            ->help(trans(self::T.'.owner_help'));
        $form->text('name', trans(self::T.'.name'))->rules('required|max:255');
        $form->textarea('description', trans(self::T.'.description'));
        $form->text('document', trans(self::T.'.document'))->rules('nullable|max:20');
        $form->text('crmv', trans(self::T.'.crmv'));
        $form->text('phone', trans(self::T.'.phone'));
        $form->text('whatsapp', trans(self::T.'.whatsapp'));
        $form->email('email', trans(self::T.'.email'));
        $form->url('website', trans(self::T.'.website'));
        $form->text('instagram', trans(self::T.'.instagram'));
        $form->text('address', trans(self::T.'.address'));
        $form->text('city', trans(self::T.'.city'));
        $form->text('state', trans(self::T.'.state'))->rules('nullable|size:2');
        $form->decimal('lat', trans(self::T.'.lat'));
        $form->decimal('lng', trans(self::T.'.lng'));
        $form->textarea('opening_hours', trans(self::T.'.opening_hours'));
        $form->textarea('services', trans(self::T.'.services'));
        $form->switch('emergency_24h', trans(self::T.'.emergency_24h'));
        $form->switch('social_price', trans(self::T.'.social_price'));
        $form->image('logo_path', trans(self::T.'.logo'))->disk('public')->move('clinics')->uniqueName()->rules('image');
        $form->select('status', trans(self::T.'.status'))->options(ModerationStatus::options())->default('approved')->rules('required');
        $form->textarea('rejection_reason', trans(self::T.'.rejection_reason'));

        return $form;
    }
}
