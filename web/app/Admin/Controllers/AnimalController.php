<?php

namespace App\Admin\Controllers;

use App\Enums\AnimalSex;
use App\Enums\AnimalSize;
use App\Enums\AnimalStatus;
use App\Enums\Species;
use App\Models\Animal;
use App\Models\Organization;
use Encore\Admin\Controllers\AdminController;
use Encore\Admin\Form;
use Encore\Admin\Grid;
use Encore\Admin\Show;

/**
 * Animals for adoption. Approving a listing (status "available") makes it public.
 */
class AnimalController extends AdminController
{
    private const T = 'custoamigo.common';

    protected function title()
    {
        return trans('custoamigo.resources.animals.title');
    }

    protected function grid()
    {
        $grid = new Grid(new Animal());
        $grid->model()->with(['photos', 'organization'])->orderByDesc('id');

        $grid->id('ID')->sortable();
        $grid->column('cover', trans(self::T.'.cover'))->display(function () {
            $photo = $this->photos->first();

            return $photo ? '<img src="/storage/'.e($photo->thumb_path ?: $photo->path).'" style="width:56px;height:56px;object-fit:cover;border-radius:8px">' : '';
        });
        $grid->name(trans(self::T.'.name'))->sortable();
        $grid->species(trans(self::T.'.species'))->using(Species::options());
        $grid->sex(trans(self::T.'.sex'))->using(AnimalSex::options());
        $grid->column('organization.name', trans(self::T.'.organization'));
        $grid->status(trans(self::T.'.status'))->editable('select', AnimalStatus::options());
        $grid->published_at(trans(self::T.'.published_at'))->sortable();

        $grid->filter(function ($filter) {
            $filter->disableIdFilter();
            $filter->ilike('name', trans(self::T.'.name'));
            $filter->equal('status', trans(self::T.'.status'))->select(AnimalStatus::options());
            $filter->equal('species', trans(self::T.'.species'))->select(Species::options());
            $filter->equal('organization_id', trans(self::T.'.organization'))->select(Organization::pluck('name', 'id'));
        });
        $grid->quickSearch('name', 'breed');

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(Animal::with(['photos', 'organization'])->findOrFail($id));

        $show->id('ID');
        $show->name(trans(self::T.'.name'));
        $show->species(trans(self::T.'.species'))->as(fn (?Species $v) => $v?->label());
        $show->sex(trans(self::T.'.sex'))->as(fn (?AnimalSex $v) => $v?->label());
        $show->size(trans(self::T.'.size'))->as(fn (?AnimalSize $v) => $v?->label());
        $show->age_months(trans(self::T.'.age_months'));
        $show->breed(trans(self::T.'.breed'));
        $show->color(trans(self::T.'.color'));
        $show->description(trans(self::T.'.description'));
        $show->temperament(trans(self::T.'.temperament'));
        $show->special_needs(trans(self::T.'.special_needs'));
        $show->status(trans(self::T.'.status'))->as(fn (?AnimalStatus $v) => $v?->label());
        $show->rejection_reason(trans(self::T.'.rejection_reason'));
        $show->photos(trans(self::T.'.photos'))->as(fn ($photos) => $photos->map(
            fn ($p) => '<img src="/storage/'.e($p->thumb_path ?: $p->path).'" style="width:120px;height:120px;object-fit:cover;border-radius:8px;margin:2px">'
        )->implode(''))->unescape();
        $show->created_at(trans('admin.created_at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new Animal());

        $form->select('organization_id', trans(self::T.'.organization'))
            ->options(Organization::orderBy('name')->pluck('name', 'id'))->rules('required');
        $form->text('name', trans(self::T.'.name'))->rules('required|max:255');
        $form->select('species', trans(self::T.'.species'))->options(Species::options())->default('dog')->rules('required');
        $form->select('sex', trans(self::T.'.sex'))->options(AnimalSex::options())->default('unknown')->rules('required');
        $form->select('size', trans(self::T.'.size'))->options(AnimalSize::options());
        $form->number('age_months', trans(self::T.'.age_months'))->min(0)->max(360);
        $form->text('breed', trans(self::T.'.breed'));
        $form->text('color', trans(self::T.'.color'));
        $form->textarea('description', trans(self::T.'.description'));
        $form->textarea('temperament', trans(self::T.'.temperament'));
        $form->switch('vaccinated', trans(self::T.'.vaccinated'));
        $form->switch('neutered', trans(self::T.'.neutered'));
        $form->switch('dewormed', trans(self::T.'.dewormed'));
        $form->switch('good_with_kids', trans(self::T.'.good_with_kids'));
        $form->switch('good_with_dogs', trans(self::T.'.good_with_dogs'));
        $form->switch('good_with_cats', trans(self::T.'.good_with_cats'));
        $form->textarea('special_needs', trans(self::T.'.special_needs'));
        $form->select('status', trans(self::T.'.status'))->options(AnimalStatus::options())->default('available')->rules('required');
        $form->textarea('rejection_reason', trans(self::T.'.rejection_reason'));

        $form->hasMany('photos', trans(self::T.'.photos'), function (Form\NestedForm $form) {
            $form->image('path', trans(self::T.'.photo'))->disk('public')->move('animals')->uniqueName()->rules('required|image');
            $form->number('position', trans(self::T.'.position'))->default(0);
        });

        return $form;
    }
}
