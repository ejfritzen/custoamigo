<?php

namespace App\Enums\Concerns;

/**
 * Localized labels for backed enums, replacing BenSampo's LocalizedEnum.
 * Translations live in lang/{locale}/enums.php, keyed by the enum class.
 */
trait HasLabels
{
    public function label(): string
    {
        return __('enums.' . static::class . '.' . $this->value);
    }

    /**
     * [value => translated label], ready for forms, filters and grids.
     */
    public static function options(): array
    {
        $options = [];
        foreach (static::cases() as $case) {
            $options[$case->value] = $case->label();
        }

        return $options;
    }

    /**
     * Raw backing values, for validation and documentation.
     */
    public static function values(): array
    {
        return array_column(static::cases(), 'value');
    }
}
