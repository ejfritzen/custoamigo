<?php

namespace App\Jobs;

use App\Models\ScheduledTask;
use App\Models\ScheduledTaskRun;
use Illuminate\Bus\Queueable;
use Illuminate\Contracts\Queue\ShouldQueue;
use Illuminate\Foundation\Bus\Dispatchable;
use Illuminate\Queue\InteractsWithQueue;
use Illuminate\Support\Facades\Artisan;

/**
 * Botao "Executar agora". As execucoes pelo horario nao passam pela fila (ver App\Services\DatabaseSchedule).
 */
class RunScheduledTask implements ShouldQueue
{
    use Dispatchable, InteractsWithQueue, Queueable;

    public $tries = 1;
    public $timeout = 0;

    public function __construct(public int $taskId)
    {
        $this->onQueue('low');
    }

    public function handle()
    {
        $task = ScheduledTask::find($this->taskId);

        if (!$task) {
            return;
        }

        $busy = $task->without_overlapping && $task->runs()->where('status', 'running')
            ->where('started_at', '>', now()->subDay())->exists();

        $startedAt = microtime(true);
        $run = ScheduledTaskRun::start($task, 'manual');

        if ($busy) {
            $run->finish('skipped', 'A execucao anterior ainda nao terminou.', $startedAt);

            return;
        }

        try {
            if (!array_key_exists($task->command, config('scheduler.commands'))) {
                $run->finish('failed', "Comando nao permitido: {$task->command}", $startedAt);

                return;
            }

            // Artisan::call interpreta o texto como argumentos do comando; nao passa por uma shell
            $exitCode = Artisan::call($task->commandLine());
            $run->finish($exitCode === 0 ? 'success' : 'failed', Artisan::output(), $startedAt);
        } catch (\Throwable $e) {
            report($e);
            $run->finish('failed', $e->getMessage(), $startedAt);
        }
    }
}
