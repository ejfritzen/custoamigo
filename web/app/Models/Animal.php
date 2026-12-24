<?php

namespace App\Models;

use Encore\Admin\Traits\DefaultDatetimeFormat;
use App\Enums\AnimalSex;
use App\Enums\AnimalSize;
use App\Enums\AnimalStatus;
use App\Enums\Species;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;

class Animal extends Model
{
    use DefaultDatetimeFormat;
    use SoftDeletes;

    /** Listings visible to the public. */
    public const PUBLIC_STATUSES = ['available', 'in_process'];

    protected $fillable = [
        'organization_id', 'name', 'species', 'sex', 'size', 'age_months', 'breed', 'color',
        'description', 'temperament', 'vaccinated', 'neutered', 'dewormed', 'good_with_kids',
        'good_with_dogs', 'good_with_cats', 'special_needs', 'status', 'rejection_reason',
        'published_at',
    ];

    protected $attributes = ['status' => 'pending', 'species' => 'dog', 'sex' => 'unknown'];

    protected $casts = [
        'species' => Species::class,
        'sex' => AnimalSex::class,
        'size' => AnimalSize::class,
        'status' => AnimalStatus::class,
        'vaccinated' => 'boolean',
        'neutered' => 'boolean',
        'dewormed' => 'boolean',
        'good_with_kids' => 'boolean',
        'good_with_dogs' => 'boolean',
        'good_with_cats' => 'boolean',
        'published_at' => 'datetime',
    ];

    public function organization(): BelongsTo
    {
        return $this->belongsTo(Organization::class);
    }

    public function photos(): HasMany
    {
        return $this->hasMany(AnimalPhoto::class)->orderBy('position')->orderBy('id');
    }

    public function scopePublic(Builder $query): Builder
    {
        return $query->whereIn('status', self::PUBLIC_STATUSES)
            ->whereHas('organization', fn (Builder $q) => $q->approved());
    }

    protected static function booted(): void
    {
        // Stamp the publication date the first time an animal becomes visible.
        static::saving(function (Animal $animal) {
            if (in_array($animal->status->value, self::PUBLIC_STATUSES, true) && !$animal->published_at) {
                $animal->published_at = now();
            }
        });
    }
}
