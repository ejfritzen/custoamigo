<?php

namespace App\Console;

use App\Services\DatabaseSchedule;
use Illuminate\Console\Scheduling\Schedule;
use Illuminate\Foundation\Console\Kernel as ConsoleKernel;

class Kernel extends ConsoleKernel
{
    /**
     * As tarefas vem da tabela scheduled_tasks (painel: Tools > Scheduled Tasks).
     */
    protected function schedule(Schedule $schedule)
    {
        $this->app->make(DatabaseSchedule::class)->register($schedule);
    }

    protected function commands()
    {
        $this->load(__DIR__ . '/Commands');
    }
}
