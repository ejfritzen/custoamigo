<?php

namespace App\Admin\Actions\ScheduledTasks;

use App\Jobs\RunScheduledTask;
use Encore\Admin\Actions\RowAction;
use Illuminate\Database\Eloquent\Model;

class RunNow extends RowAction
{
    /**
     * Os botoes de acao nao passam pelas permissoes de rota: a verificacao e feita aqui.
     */
    public function authorize($user, $model)
    {
        return $user->isAdministrator();
    }

    public function handle(Model $model)
    {
        RunScheduledTask::dispatch($model->id);

        return $this->response()->success(trans('base.tasks.queued'))->refresh();
    }

    public function dialog()
    {
        $this->name = trans('base.tasks.run_now');
        $this->confirm(trans('base.tasks.run_now') . '?');
    }
}
