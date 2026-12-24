<?php

namespace App\Admin\Controllers;

use App\Enums\CustomerStatus;
use App\Models\Customer;
use Encore\Admin\Controllers\AdminController;
use Encore\Admin\Form;
use Encore\Admin\Grid;
use Encore\Admin\Show;
use Illuminate\Support\Facades\Validator;

/**
 * Exemplo de controlo: copie este ficheiro para criar os seus (ver docs/NOVO-CONTROLO.md).
 */
class CustomerController extends AdminController
{
    protected function title()
    {
        return trans('base.customers.title');
    }

    protected function grid()
    {
        $grid = new Grid(new Customer());
        $grid->model()->orderBy('name');

        $grid->column('id', 'ID')->sortable();
        $grid->column('name', trans('base.customers.name'))->sortable();
        $grid->column('email', trans('base.customers.email'))->sortable();
        $grid->column('tax_id', trans('base.customers.tax_id'));
        $grid->column('phone', trans('base.customers.phone'));
        $grid->column('status', trans('base.customers.status'))
            ->display(fn ($status) => CustomerStatus::options()[$status instanceof CustomerStatus ? $status->value : $status] ?? '');
        $grid->column('created_at', trans('admin.created_at'))->sortable();

        $grid->filter(function (Grid\Filter $filter) {
            $filter->disableIdFilter();
            $filter->ilike('name', trans('base.customers.name'));
            $filter->ilike('email', trans('base.customers.email'));
            $filter->equal('status', trans('base.customers.status'))->select(CustomerStatus::options());
        });

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Customer::findOrFail($id));

        foreach (['name', 'email', 'tax_id', 'phone'] as $field) {
            $show->field($field, trans("base.customers.$field"));
        }
        $show->field('status', trans('base.customers.status'))
            ->as(fn ($status) => CustomerStatus::options()[$status->value] ?? '');
        $show->field('notes', trans('base.customers.notes'));
        $show->field('created_at', trans('admin.created_at'));
        $show->field('updated_at', trans('admin.updated_at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Customer());

        $form->text('name', trans('base.customers.name'))->required();
        $form->email('email', trans('base.customers.email'))->required();
        $form->text('tax_id', trans('base.customers.tax_id'));
        $form->text('phone', trans('base.customers.phone'));
        $form->select('status', trans('base.customers.status'))
            ->options(CustomerStatus::options())
            ->default(CustomerStatus::Active->value)
            ->required();
        $form->textarea('notes', trans('base.customers.notes'));

        // mesmas regras da API
        $form->submitted(function (Form $form) {
            $id = request()->route('customer');
            $validator = Validator::make(request()->all(), Customer::rules($id, $form->isEditing() && request()->has('_editable')));

            if ($validator->fails()) {
                return back()->withInput()->withErrors($validator);
            }
        });

        return $form;
    }
}
