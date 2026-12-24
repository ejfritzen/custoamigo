<?php

namespace App\Services;

use App\Models\ScheduledTask;
use App\Models\ScheduledTaskRun;
use Illuminate\Console\Scheduling\Event;
use Illuminate\Console\Scheduling\Schedule;
use Illuminate\Support\Facades\Schema;

/**
 * Regista no agendador as tarefas da tabela scheduled_tasks.
 *
 * Cada tarefa corre como comando do proprio agendador (sem passar pela fila); o historico e gravado a volta.
 * O schedule:work arranca um schedule:run novo a cada minuto, por isso o painel nao precisa de reinicio.
 */
class DatabaseSchedule
{
    public function __construct(private TaskSchedule $taskSchedule)
    {
    }

    public function register(Schedule $schedule): void
    {
        try {
            if (!Schema::hasTable('scheduled_tasks')) {
                return;
            }

            $tasks = ScheduledTask::where('is_active', true)->orderBy('id')->get();
        } catch (\Throwable $e) {
            report($e);

            return;
        }

        foreach ($tasks as $task) {
            try {
                $this->registerTask($schedule, $task);
            } catch (\Throwable $e) {
                // uma tarefa mal preenchida nao pode impedir as outras
                report($e);
            }
        }
    }

    private function registerTask(Schedule $schedule, ScheduledTask $task): void
    {
        $resolved = $this->taskSchedule->resolve($task);

        // o comando e confirmado aqui: o registo pode ter sido alterado fora do painel
        if ($resolved['reason'] || !array_key_exists($task->command, config('scheduler.commands'))) {
            return;
        }

        foreach ($resolved['crons'] as $index => $cron) {
            $event = $schedule->command($task->commandLine())->cron($cron)->description($task->name);

            if ($minutes = $resolved['interval']) {
                $event->when(fn () => $this->taskSchedule->intervalDue($minutes));
            }

            if ($task->window_start && $task->window_end) {
                $event->between($task->window_start, $task->window_end);
            }

            if ($task->without_overlapping) {
                // um bloqueio por tarefa, mesmo que outra use o mesmo comando e horario
                $event->createMutexNameUsing("framework/scheduled-task-{$task->id}-{$index}")
                    ->withoutOverlapping()
                    ->skip(fn () => rescue(fn () => $task->hasManualRunInProgress(), false));
            }

            $this->recordHistory($event, $task, $index);
        }
    }

    private function recordHistory(Event $event, ScheduledTask $task, int $index): void
    {
        $file = $this->outputFile("{$task->id}-{$index}");

        if ($file) {
            $event->sendOutputTo($file);
        }

        $run = null;
        $startedAt = 0.0;

        // o historico nunca impede o comando de correr
        $event->before(function () use ($task, &$run, &$startedAt) {
            $startedAt = microtime(true);
            $run = rescue(fn () => ScheduledTaskRun::start($task, 'schedule'));
        });

        $event->after(function () use ($event, $file, &$run, &$startedAt) {
            rescue(function () use ($event, $file, $run, $startedAt) {
                $output = $file && is_file($file) ? file_get_contents($file) : '';
                $run?->finish($event->exitCode === 0 ? 'success' : 'failed', $output, $startedAt);
            });
        });
    }

    /** Ficheiro para a saida do comando; null se nao puder ser escrito (um redirect falhado impediria o comando). */
    private function outputFile(string $name): ?string
    {
        $directory = storage_path('logs/scheduled-tasks');

        if (!is_dir($directory) && !@mkdir($directory, 0775, true) && !is_dir($directory)) {
            return null;
        }

        $file = "$directory/$name.log";

        return is_writable($directory) && (!file_exists($file) || is_writable($file)) ? $file : null;
    }
}
