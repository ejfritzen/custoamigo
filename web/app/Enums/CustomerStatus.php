<?php

namespace App\Enums;

enum CustomerStatus: string
{
    case Active = 'active';
    case Inactive = 'inactive';
    case Blocked = 'blocked';

    /** @return array<string, string> valor => texto traduzido */
    public static function options(): array
    {
        $options = [];
        foreach (self::cases() as $case) {
            $options[$case->value] = trans('base.customers.statuses.' . $case->value);
        }

        return $options;
    }
}
