<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class ClinicResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        $owner = $request->routeIs('api.my.*');

        return [
            'id' => $this->id,
            'name' => $this->name,
            'description' => $this->description,
            'phone' => $this->phone,
            'whatsapp' => $this->whatsapp,
            'email' => $this->email,
            'website' => $this->website,
            'instagram' => $this->instagram,
            'address' => $this->address,
            'city' => $this->city,
            'state' => $this->state,
            'lat' => $this->lat,
            'lng' => $this->lng,
            'opening_hours' => $this->opening_hours,
            'services' => $this->services,
            'emergency_24h' => $this->emergency_24h,
            'social_price' => $this->social_price,
            'logo_url' => $this->logoUrl(),
            'distance_km' => $this->when(isset($this->distance_km), fn () => round((float) $this->distance_km, 1)),
            $this->mergeWhen($owner, fn () => [
                'document' => $this->document,
                'crmv' => $this->crmv,
                'status' => $this->status->value,
                'status_label' => $this->status->label(),
                'rejection_reason' => $this->rejection_reason,
            ]),
        ];
    }
}
