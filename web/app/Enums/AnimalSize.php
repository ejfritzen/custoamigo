<?php

namespace App\Enums;

use App\Enums\Concerns\HasLabels;

enum AnimalSize: string
{
    use HasLabels;

    case Small = 'small';
    case Medium = 'medium';
    case Large = 'large';
}
