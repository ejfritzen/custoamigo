<?php

namespace App\Models;

use Encore\Admin\Traits\DefaultDatetimeFormat;
use Illuminate\Database\Eloquent\Model;

class ScheduledTaskRun extends Model
{
    use DefaultDatetimeFormat;

    public $timestamps = false;

    protected $fillable = ['scheduled_task_id', 'trigger', 'status', 'started_at', 'finished_at', 'duration_ms', 'output'];

    protected $casts = ['started_at' => 'datetime', 'finished_at' => 'datetime'];

    public function task()
    {
        return $this->belongsTo(ScheduledTask::class, 'scheduled_task_id')->withTrashed();
    }

    public static function start(ScheduledTask $task, string $trigger): self
    {
        return $task->runs()->create(['trigger' => $trigger, 'status' => 'running', 'started_at' => now()]);
    }

    /** Fecha a execucao e guarda so as ultimas de cada tarefa. */
    public function finish(string $status, string $output, float $startedAt): void
    {
        $this->update([
            'status' => $status,
            // a saida de um comando pode ter bytes que o PostgreSQL recusa
            'output' => mb_substr(str_replace("\0", '', mb_convert_encoding($output, 'UTF-8', 'UTF-8')), -20000),
            'finished_at' => now(),
            'duration_ms' => (int) round((microtime(true) - $startedAt) * 1000),
        ]);

        $oldest = static::where('scheduled_task_id', $this->scheduled_task_id)->orderByDesc('id')
            ->skip(config('scheduler.keep_runs'))->value('id');

        if ($oldest) {
            static::where('scheduled_task_id', $this->scheduled_task_id)->where('id', '<=', $oldest)->delete();
        }
    }
}
