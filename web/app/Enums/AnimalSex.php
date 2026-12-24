<?php

namespace App\Enums;

use App\Enums\Concerns\HasLabels;

enum AnimalSex: string
{
    use HasLabels;

    case Female = 'female';
    case Male = 'male';
    case Unknown = 'unknown';
}
