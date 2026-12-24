<?php

namespace App\Services;

use App\Models\ScheduledTask;
use Carbon\Carbon;
use Cron\CronExpression;

/**
 * Transforma o registo de uma tarefa no que o agendador do Laravel entende.
 *
 * Qualquer campo de horario aceita um valor fixo ou "config:tasks.x", lido de Tools > Config.
 * So chaves "tasks." sao aceites, para a tarefa nao expor outras configuracoes (chaves, senhas).
 */
class TaskSchedule
{
    public const TYPES = ['cron', 'times', 'monthly', 'interval'];
    public const OPERATORS = ['equals', 'filled'];
    public const CONFIG_PREFIX = 'tasks.';

    /**
     * @return array{crons: string[], interval: ?int, reason: ?string} reason preenchido = a tarefa nao corre
     */
    public function resolve(ScheduledTask $task): array
    {
        $result = ['crons' => [], 'interval' => null, 'reason' => null];

        if (!$task->is_active) {
            return ['reason' => trans('base.tasks.reason_inactive')] + $result;
        }

        $environments = $this->split($task->environment, ',');
        if ($environments && !app()->environment($environments)) {
            return ['reason' => trans('base.tasks.reason_environment', ['value' => $task->environment])] + $result;
        }

        if ($task->condition_key && !$this->conditionMet($task)) {
            $expected = $task->condition_operator === 'filled'
                ? trans('base.tasks.operators.filled')
                : "= {$task->condition_value}";

            return ['reason' => trans('base.tasks.reason_condition', ['value' => "{$task->condition_key} $expected"])] + $result;
        }

        switch ($task->type) {
            case 'times':
                foreach ($this->times($task, true) as [$hour, $minute]) {
                    $result['crons'][] = "$minute $hour * * *";
                }
                break;

            case 'monthly':
                $day = (int) $this->value($task->month_day);
                if ($day >= 1 && $day <= 31) {
                    // o desvio nao muda o dia do mes: fica limitado a 00:00 - 23:59
                    foreach ($this->times($task, false) as [$hour, $minute]) {
                        $result['crons'][] = "$minute $hour $day * *";
                    }
                }
                break;

            case 'interval':
                $minutes = (int) $this->value($task->interval_minutes);
                if ($minutes >= 1 && $minutes <= 1440) {
                    $result['crons'][] = '* * * * *';
                    $result['interval'] = $minutes;
                }
                break;

            default:
                $cron = $this->value($task->cron);
                if ($cron !== '' && CronExpression::isValidExpression($cron)) {
                    $result['crons'][] = $cron;
                }
        }

        if (!$result['crons']) {
            $result['reason'] = trans('base.tasks.reason_invalid');
        }

        return $result;
    }

    /** A cada N minutos, contados desde a meia-noite (funciona tambem com N = 90). */
    public function intervalDue(int $minutes, ?Carbon $now = null): bool
    {
        $now ??= Carbon::now(config('app.timezone'));

        return ($now->hour * 60 + $now->minute) % $minutes === 0;
    }

    /** Proxima execucao, considerando o intervalo e a janela horaria; null se nao houver nas proximas. */
    public function nextRun(ScheduledTask $task, array $resolved): ?Carbon
    {
        $next = null;

        foreach ($resolved['crons'] as $cron) {
            $date = Carbon::now(config('app.timezone'));

            for ($i = 0; $i < 3000; $i++) {
                $date = Carbon::instance((new CronExpression($cron))->getNextRunDate($date));

                if ($this->inWindow($task, $date)
                    && (!$resolved['interval'] || $this->intervalDue($resolved['interval'], $date))) {
                    $next = $next && $next < $date ? $next : $date;
                    break;
                }
            }
        }

        return $next;
    }

    private function inWindow(ScheduledTask $task, Carbon $date): bool
    {
        [$start, $end, $time] = [$task->window_start, $task->window_end, $date->format('H:i')];

        if (!$start || !$end) {
            return true;
        }

        // como o between() do agendador: fim menor que o inicio atravessa a meia-noite
        return $start <= $end ? $time >= $start && $time <= $end : $time >= $start || $time <= $end;
    }

    /** Resolve "config:tasks.x"; qualquer outro texto e o proprio valor. */
    public function value(?string $value): string
    {
        $value = trim((string) $value);

        if (!str_starts_with($value, 'config:')) {
            return $value;
        }

        return $this->setting(substr($value, 7));
    }

    private function setting(string $key): string
    {
        if (!str_starts_with($key, self::CONFIG_PREFIX)) {
            return '';
        }

        $value = config($key);

        if (is_bool($value)) {
            return $value ? '1' : '0';
        }

        return is_scalar($value) ? trim((string) $value) : '';
    }

    private function conditionMet(ScheduledTask $task): bool
    {
        $value = $this->setting($task->condition_key);

        return $task->condition_operator === 'filled'
            ? $value !== ''
            : $value === trim((string) $task->condition_value);
    }

    /** @return array<int, array{int, int}> horas e minutos ja com o desvio aplicado */
    private function times(ScheduledTask $task, bool $wrap): array
    {
        $times = [];

        foreach ($this->split($this->value($task->times), ';') as $time) {
            if (!preg_match('/^([01]?\d|2[0-3]):([0-5]\d)$/', $time, $match)) {
                continue;
            }

            $total = $match[1] * 60 + $match[2] + (int) $task->offset_minutes;
            $total = $wrap ? (($total % 1440) + 1440) % 1440 : max(0, min(1439, $total));
            $times[] = [intdiv($total, 60), $total % 60];
        }

        return $times;
    }

    private function split(?string $value, string $separator): array
    {
        return array_values(array_filter(array_map('trim', explode($separator, (string) $value)), 'strlen'));
    }
}
