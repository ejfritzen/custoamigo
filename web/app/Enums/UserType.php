<?php

namespace App\Enums;

use App\Enums\Concerns\HasLabels;

enum UserType: string
{
    use HasLabels;

    case Adopter = 'adopter';
    case Organization = 'organization';
    case Clinic = 'clinic';
}
