<?php

namespace App\Enums;

use App\Enums\Concerns\HasLabels;

/**
 * Lifecycle of an animal listing. "pending" waits for admin approval; "adopted" is only
 * reached through the supervised adoption flow, never set directly by an ONG.
 */
enum AnimalStatus: string
{
    use HasLabels;

    case Pending = 'pending';
    case Available = 'available';
    case InProcess = 'in_process';
    case Adopted = 'adopted';
    case Archived = 'archived';
}
