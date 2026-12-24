<?php

namespace App\Rules;

use App\Services\TaskSchedule;
use Closure;
use Cron\CronExpression;
use Illuminate\Contracts\Validation\ValidationRule;

/**
 * Valida um campo de horario: valor fixo do tipo indicado, ou "config:tasks.x".
 */
class ScheduleValue implements ValidationRule
{
    public function __construct(private string $kind)
    {
    }

    public function validate(string $attribute, mixed $value, Closure $fail): void
    {
        $value = trim((string) $value);

        if (str_starts_with($value, 'config:')) {
            if (!str_starts_with(substr($value, 7), TaskSchedule::CONFIG_PREFIX)) {
                $fail(trans('base.tasks.invalid_config_key'));
            }

            return;
        }

        $valid = match ($this->kind) {
            'cron' => CronExpression::isValidExpression($value),
            'times' => preg_match('/^\s*([01]?\d|2[0-3]):[0-5]\d(\s*;\s*([01]?\d|2[0-3]):[0-5]\d)*\s*;?$/', $value) === 1,
            'time' => preg_match('/^([01]\d|2[0-3]):[0-5]\d$/', $value) === 1,
            'day' => ctype_digit($value) && $value >= 1 && $value <= 31,
            'minutes' => ctype_digit($value) && $value >= 1 && $value <= 1440,
        };

        if (!$valid) {
            $fail(trans("base.tasks.invalid_{$this->kind}"));
        }
    }
}
