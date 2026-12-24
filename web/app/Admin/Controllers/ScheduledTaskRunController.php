<?php

namespace App\Admin\Controllers;

use App\Models\ScheduledTask;
use App\Models\ScheduledTaskRun;
use Encore\Admin\Controllers\AdminController;
use Encore\Admin\Grid;

/**
 * Historico de execucoes (so leitura).
 */
class ScheduledTaskRunController extends AdminController
{
    public static function badge(string $status): string
    {
        $colors = ['success' => 'success', 'failed' => 'danger', 'running' => 'info', 'skipped' => 'warning'];

        return sprintf('<span class="label label-%s">%s</span>', $colors[$status] ?? 'default', e($status));
    }

    protected function title()
    {
        return trans('base.tasks.history');
    }

    protected function grid()
    {
        $grid = new Grid(new ScheduledTaskRun());
        $grid->model()->with('task')->orderByDesc('id');

        $grid->column('task.name', trans('base.tasks.name'));
        $grid->column('trigger', trans('base.tasks.trigger'));
        $grid->column('status', trans('base.tasks.status'))->display(fn ($status) => ScheduledTaskRunController::badge($status));
        $grid->column('started_at', trans('base.tasks.started_at'));
        $grid->column('duration_ms', trans('base.tasks.duration'))->display(fn ($ms) => $ms === null ? '-' : "$ms ms");
        $grid->column('output', trans('base.tasks.output'))->display(fn ($output) => '<pre style="max-height:150px;max-width:600px;overflow:auto">' . e(trim((string) $output)) . '</pre>');

        $grid->filter(function (Grid\Filter $filter) {
            $filter->disableIdFilter();
            $filter->equal('scheduled_task_id', trans('base.tasks.name'))
                ->select(ScheduledTask::withTrashed()->orderBy('name')->pluck('name', 'id')->all());
            $filter->equal('status', trans('base.tasks.status'))
                ->select(['success' => 'success', 'failed' => 'failed', 'running' => 'running', 'skipped' => 'skipped']);
        });

        $grid->disableCreateButton();
        $grid->disableActions();
        $grid->disableExport();
        $grid->disableRowSelector();

        return $grid;
    }
}
