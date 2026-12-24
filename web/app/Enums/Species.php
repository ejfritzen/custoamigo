<?php

namespace App\Enums;

use App\Enums\Concerns\HasLabels;

enum Species: string
{
    use HasLabels;

    case Dog = 'dog';
    case Cat = 'cat';
    case Other = 'other';
}
