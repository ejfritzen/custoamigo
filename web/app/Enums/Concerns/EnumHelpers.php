<?php

namespace App\Enums\Concerns;

use Illuminate\Support\Facades\Lang;
use Illuminate\Support\Str;

/**
 * Helpers shared by the native backed enums (replacement for BenSampo\Enum\Enum).
 */
trait EnumHelpers
{
    /**
     * [case name => value]
     */
    public static function asArray(): array
    {
        $array = [];
        foreach (self::cases() as $case) {
            $array[$case->name] = $case->value;
        }
        return $array;
    }

    public static function getValues(): array
    {
        return array_column(self::cases(), 'value');
    }

    public static function getKeys(): array
    {
        return array_column(self::cases(), 'name');
    }

    public static function hasKey(string $key): bool
    {
        return in_array($key, self::getKeys(), true);
    }

    public static function hasValue($value): bool
    {
        return in_array($value, self::getValues(), true);
    }

    /**
     * [value => description]
     */
    public static function asSelectArray(): array
    {
        $selectArray = [];
        foreach (self::asArray() as $value) {
            $selectArray[$value] = static::getDescription($value);
        }
        return $selectArray;
    }

    public static function getDescription($value): string
    {
        return self::baseDescription($value);
    }

    /**
     * Localized description (lang file "enums.<class>.<value>") or the friendly case name.
     */
    protected static function baseDescription($value): string
    {
        $key = 'enums.' . static::class . '.' . $value;
        if (Lang::has($key)) {
            return __($key);
        }

        $name = (string) $value;
        foreach (self::cases() as $case) {
            if ($case->value == $value) {
                $name = $case->name;
                break;
            }
        }
        if (ctype_upper(preg_replace('/[^a-zA-Z]/', '', $name))) {
            $name = strtolower($name);
        }
        return ucfirst(str_replace('_', ' ', Str::snake($name)));
    }
}
