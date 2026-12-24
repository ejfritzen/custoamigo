<?php

namespace App\Admin\Controllers;

use App\Admin\Actions\ScheduledTasks\RunNow;
use App\Models\ScheduledTask;
use App\Rules\ScheduleValue;
use App\Services\TaskSchedule;
use Encore\Admin\Controllers\AdminController;
use Encore\Admin\Form;
use Encore\Admin\Grid;
use Encore\Admin\Show;
use Illuminate\Validation\Rule;

class ScheduledTaskController extends AdminController
{
    protected function title()
    {
        return trans('base.tasks.title');
    }

    private static function typeOptions(): array
    {
        return collect(TaskSchedule::TYPES)->mapWithKeys(fn ($type) => [$type => trans("base.tasks.types.$type")])->all();
    }

    /** Resumo do horario tal como foi configurado. */
    public static function describe(ScheduledTask $task): string
    {
        $offset = $task->offset_minutes ? sprintf(' (%+d min)', $task->offset_minutes) : '';

        $window = $task->window_start && $task->window_end ? " [{$task->window_start} - {$task->window_end}]" : '';

        return match ($task->type) {
            'times' => $task->times . $offset,
            'monthly' => trans('base.tasks.month_day') . ' ' . $task->month_day . ', ' . $task->times . $offset,
            'interval' => trans('base.tasks.every', ['minutes' => $task->interval_minutes]),
            default => (string) $task->cron,
        } . $window;
    }

    protected function grid()
    {
        $grid = new Grid(new ScheduledTask());
        $grid->model()->with('lastRun')->orderBy('name');

        $grid->column('name', trans('base.tasks.name'))->sortable();
        $grid->column('command', trans('base.tasks.command'))
            ->display(fn ($command) => '<code>' . e(trim($command . ' ' . $this->parameters)) . '</code>');
        $grid->column('schedule', trans('base.tasks.schedule'))->display(function () {
            return e(ScheduledTaskController::describe($this));
        });
        $grid->column('next_run', trans('base.tasks.next_run'))->display(function () {
            $schedule = new TaskSchedule();
            $resolved = $schedule->resolve($this);

            return $resolved['reason']
                ? '<span class="text-muted">' . e($resolved['reason']) . '</span>'
                : e($schedule->nextRun($this, $resolved)?->format('Y-m-d H:i') ?? '-');
        });
        $grid->column('is_active', trans('base.tasks.is_active'))->switch();
        $grid->column('last_run', trans('base.tasks.last_run'))->display(function () {
            $run = $this->lastRun;

            return $run ? ScheduledTaskRunController::badge($run->status) . ' ' . e($run->started_at->format('Y-m-d H:i')) : '-';
        });
        $grid->column('history', trans('base.tasks.history'))->display(function () {
            return sprintf('<a href="%s"><i class="fa fa-history"></i></a>', admin_url('scheduled-task-runs?scheduled_task_id=' . $this->id));
        });

        $grid->disableExport();
        $grid->setActionClass(Grid\Displayers\DropdownActions::class);
        $grid->actions(fn ($actions) => $actions->add(new RunNow()));

        return $grid;
    }

    protected function detail($id)
    {
        $show = new Show(ScheduledTask::findOrFail($id));

        foreach (['name', 'command', 'parameters', 'type', 'cron', 'times', 'month_day', 'interval_minutes',
            'offset_minutes', 'window_start', 'window_end', 'condition_key', 'condition_operator', 'condition_value',
            'environment'] as $field) {
            $show->field($field, trans("base.tasks.$field"));
        }
        $show->field('is_active', trans('base.tasks.is_active'))->using([1 => trans('admin.yes'), 0 => trans('admin.no')]);
        $show->field('without_overlapping', trans('base.tasks.without_overlapping'))->using([1 => trans('admin.yes'), 0 => trans('admin.no')]);
        $show->field('updated_at', trans('admin.updated_at'));

        return $show;
    }

    protected function form()
    {
        $form = new Form(new ScheduledTask());

        $commands = config('scheduler.commands');

        $form->text('name', trans('base.tasks.name'))->rules('required|max:255');
        $form->select('command', trans('base.tasks.command'))
            ->options(collect($commands)->map(fn ($label, $command) => "$command - $label")->all())
            ->rules('required|in:' . implode(',', array_keys($commands)));
        $form->text('parameters', trans('base.tasks.parameters'))->rules('nullable|max:255')->placeholder('--hours=168');
        $form->select('type', trans('base.tasks.type'))
            ->options(self::typeOptions())
            ->default('cron')
            ->rules('required|in:' . implode(',', TaskSchedule::TYPES))
            ->when('cron', function (Form $form) {
                $form->text('cron', trans('base.tasks.cron'))
                    ->rules(['nullable', 'required_if:type,cron', new ScheduleValue('cron')])
                    ->help(trans('base.tasks.cron_help'));
            })
            ->when('monthly', function (Form $form) {
                $form->text('month_day', trans('base.tasks.month_day'))
                    ->rules(['nullable', 'required_if:type,monthly', new ScheduleValue('day')])
                    ->help(trans('base.tasks.config_help'));
            })
            ->when('in', ['times', 'monthly'], function (Form $form) {
                $form->text('times', trans('base.tasks.times'))
                    ->rules(['nullable', 'required_if:type,times,monthly', new ScheduleValue('times')])
                    ->placeholder('08:00;12:00;18:00')
                    ->help(trans('base.tasks.config_help'));
                $form->number('offset_minutes', trans('base.tasks.offset_minutes'))
                    ->default(0)
                    ->help(trans('base.tasks.offset_help'));
            })
            ->when('interval', function (Form $form) {
                $form->text('interval_minutes', trans('base.tasks.interval_minutes'))
                    ->rules(['nullable', 'required_if:type,interval', new ScheduleValue('minutes')])
                    ->help(trans('base.tasks.config_help'));
            });

        $form->text('window_start', trans('base.tasks.window_start'))
            ->rules(['nullable', 'required_with:window_end', new ScheduleValue('time')])
            ->placeholder('12:10')
            ->help(trans('base.tasks.window_help'));
        $form->text('window_end', trans('base.tasks.window_end'))
            ->rules(['nullable', 'required_with:window_start', new ScheduleValue('time')])
            ->placeholder('23:49');

        $form->divider(trans('base.tasks.conditions'));
        $form->text('condition_key', trans('base.tasks.condition_key'))
            ->rules(['nullable', 'max:100', 'starts_with:' . TaskSchedule::CONFIG_PREFIX])
            ->placeholder('tasks.minha_funcao.enabled')
            ->help(trans('base.tasks.condition_help'));
        $form->select('condition_operator', trans('base.tasks.condition_operator'))
            ->options(collect(TaskSchedule::OPERATORS)->mapWithKeys(fn ($op) => [$op => trans("base.tasks.operators.$op")])->all())
            ->default('equals')
            ->rules('required|in:' . implode(',', TaskSchedule::OPERATORS));
        $form->text('condition_value', trans('base.tasks.condition_value'))->rules([
            'nullable', 'max:100',
            Rule::requiredIf(fn () => request('condition_key') && request('condition_operator') === 'equals'),
        ]);
        $form->text('environment', trans('base.tasks.environment'))
            ->rules('nullable|max:100')
            ->placeholder('production')
            ->help(trans('base.tasks.environment_help'));
        $form->divider();

        $form->switch('is_active', trans('base.tasks.is_active'))->default(1);
        $form->switch('without_overlapping', trans('base.tasks.without_overlapping'))->default(1);

        $form->saving(function (Form $form) {
            // campos vazios chegam como null; o desvio e obrigatorio na tabela
            if (request()->has('offset_minutes')) {
                $form->offset_minutes = (int) request('offset_minutes');
            }
        });

        return $form;
    }
}
