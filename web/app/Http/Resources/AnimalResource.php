<?php

namespace App\Http\Resources;

use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\JsonResource;

class AnimalResource extends JsonResource
{
    public function toArray(Request $request): array
    {
        $photos = $this->photos;
        $cover = $photos->first();

        return [
            'id' => $this->id,
            'name' => $this->name,
            'species' => $this->species->value,
            'species_label' => $this->species->label(),
            'sex' => $this->sex->value,
            'sex_label' => $this->sex->label(),
            'size' => $this->size?->value,
            'size_label' => $this->size?->label(),
            'age_months' => $this->age_months,
            'breed' => $this->breed,
            'color' => $this->color,
            'description' => $this->description,
            'temperament' => $this->temperament,
            'vaccinated' => $this->vaccinated,
            'neutered' => $this->neutered,
            'dewormed' => $this->dewormed,
            'good_with_kids' => $this->good_with_kids,
            'good_with_dogs' => $this->good_with_dogs,
            'good_with_cats' => $this->good_with_cats,
            'special_needs' => $this->special_needs,
            'status' => $this->status->value,
            'status_label' => $this->status->label(),
            'cover_url' => $cover?->thumbUrl(),
            'photos' => $photos->map(fn ($p) => [
                'id' => $p->id,
                'url' => $p->url(),
                'thumb_url' => $p->thumbUrl(),
            ])->values(),
            'city' => $this->organization?->city,
            'state' => $this->organization?->state,
            'organization' => new OrganizationResource($this->whenLoaded('organization')),
            'rejection_reason' => $this->when($request->routeIs('api.my.*'), $this->rejection_reason),
            'published_at' => $this->published_at,
        ];
    }
}
