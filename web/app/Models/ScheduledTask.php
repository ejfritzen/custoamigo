<?php

namespace App\Models;

use Encore\Admin\Traits\DefaultDatetimeFormat;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;

class ScheduledTask extends Model
{
    use DefaultDatetimeFormat, SoftDeletes;

    protected $fillable = [
        'name', 'command', 'parameters', 'type', 'cron', 'times', 'month_day', 'interval_minutes', 'offset_minutes',
        'window_start', 'window_end', 'condition_key', 'condition_operator', 'condition_value', 'environment', 'is_active', 'without_overlapping',
    ];

    protected $casts = ['is_active' => 'boolean', 'without_overlapping' => 'boolean'];

    public function runs()
    {
        return $this->hasMany(ScheduledTaskRun::class);
    }

    public function lastRun()
    {
        return $this->hasOne(ScheduledTaskRun::class)->latestOfMany();
    }

    public function commandLine(): string
    {
        return trim($this->command . ' ' . $this->parameters);
    }

    /** Ha uma execucao manual em curso? */
    public function hasManualRunInProgress(): bool
    {
        return $this->runs()->where('trigger', 'manual')->where('status', 'running')
            ->where('started_at', '>', now()->subDay())->exists();
    }
}
