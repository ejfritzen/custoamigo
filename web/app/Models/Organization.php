<?php

namespace App\Models;

use Encore\Admin\Traits\DefaultDatetimeFormat;
use App\Enums\ModerationStatus;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\Relations\HasMany;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\Storage;

class Organization extends Model
{
    use DefaultDatetimeFormat;
    use SoftDeletes;

    protected $fillable = [
        'user_id', 'name', 'description', 'document', 'email', 'phone', 'whatsapp', 'pix_key',
        'website', 'instagram', 'address', 'city', 'state', 'lat', 'lng', 'logo_path',
        'status', 'rejection_reason', 'verified_at',
    ];

    protected $attributes = ['status' => 'pending'];

    protected $casts = [
        'status' => ModerationStatus::class,
        'verified_at' => 'datetime',
        'lat' => 'float',
        'lng' => 'float',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(AppUser::class, 'user_id');
    }

    public function animals(): HasMany
    {
        return $this->hasMany(Animal::class);
    }

    public function scopeApproved(Builder $query): Builder
    {
        return $query->where('status', ModerationStatus::Approved->value);
    }

    public function isApproved(): bool
    {
        return $this->status === ModerationStatus::Approved;
    }

    public function logoUrl(): ?string
    {
        return $this->logo_path ? url('/storage/'.$this->logo_path) : null;
    }
}
