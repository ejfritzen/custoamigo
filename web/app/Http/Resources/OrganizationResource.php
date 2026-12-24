<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class OrganizationResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        // Contact data is only returned to the owner; the public learns it through the
        // supervised adoption flow.
        $owner = $request->routeIs('api.my.*');

        return [
            'id' => $this->id,
            'name' => $this->name,
            'description' => $this->description,
            'city' => $this->city,
            'state' => $this->state,
            'logo_url' => $this->logoUrl(),
            'pix_key' => $this->pix_key,
            'website' => $this->website,
            'instagram' => $this->instagram,
            'verified' => $this->verified_at !== null,
            $this->mergeWhen($owner, fn () => [
                'document' => $this->document,
                'email' => $this->email,
                'phone' => $this->phone,
                'whatsapp' => $this->whatsapp,
                'address' => $this->address,
                'lat' => $this->lat,
                'lng' => $this->lng,
                'status' => $this->status->value,
                'status_label' => $this->status->label(),
                'rejection_reason' => $this->rejection_reason,
            ]),
        ];
    }
}
