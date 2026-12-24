<?php

namespace App\Helpers;

use Carbon\Carbon;

class DateTimeHelper
{
    public static function dateTimeWithTimezone(): string
    {
        return Carbon::now(config('app.timezone'))->format('Y-m-d H:i:s');
    }
}
