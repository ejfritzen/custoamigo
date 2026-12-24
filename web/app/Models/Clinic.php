<?php

namespace App\Models;

use Encore\Admin\Traits\DefaultDatetimeFormat;
use App\Enums\ModerationStatus;
use Illuminate\Database\Eloquent\Builder;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Support\Facades\Storage;

class Clinic extends Model
{
    use DefaultDatetimeFormat;
    use SoftDeletes;

    protected $fillable = [
        'user_id', 'name', 'description', 'document', 'crmv', 'email', 'phone', 'whatsapp',
        'website', 'instagram', 'address', 'city', 'state', 'lat', 'lng', 'opening_hours',
        'services', 'emergency_24h', 'social_price', 'logo_path', 'status', 'rejection_reason',
    ];

    protected $attributes = ['status' => 'pending', 'emergency_24h' => false, 'social_price' => false];

    protected $casts = [
        'status' => ModerationStatus::class,
        'emergency_24h' => 'boolean',
        'social_price' => 'boolean',
        'lat' => 'float',
        'lng' => 'float',
    ];

    public function user(): BelongsTo
    {
        return $this->belongsTo(AppUser::class, 'user_id');
    }

    public function scopeApproved(Builder $query): Builder
    {
        return $query->where('status', ModerationStatus::Approved->value);
    }

    private const DISTANCE_SQL = '6371 * acos(least(1, greatest(-1, cos(radians(?)) * cos(radians(lat)) * cos(radians(lng) - radians(?)) + sin(radians(?)) * sin(radians(lat)))))';

    /**
     * Adds distance_km (haversine) and orders by it; $radiusKm optionally limits the results.
     */
    public function scopeNear(Builder $query, float $lat, float $lng, ?float $radiusKm = null): Builder
    {
        $query->whereNotNull('lat')->whereNotNull('lng')
            ->selectRaw('clinics.*, '.self::DISTANCE_SQL.' as distance_km', [$lat, $lng, $lat]);

        if ($radiusKm !== null) {
            // The alias cannot be used in WHERE/HAVING on PostgreSQL, so repeat the expression.
            $query->whereRaw(self::DISTANCE_SQL.' <= ?', [$lat, $lng, $lat, $radiusKm]);
        }

        return $query->orderBy('distance_km');
    }

    public function logoUrl(): ?string
    {
        return $this->logo_path ? url('/storage/'.$this->logo_path) : null;
    }
}
