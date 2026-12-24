<?php

namespace App\Http\Resources;

use Illuminate\Http\Resources\Json\JsonResource;
use OpenApi\Attributes as OA;

#[OA\Schema(schema: 'CustomerInput', required: ['name', 'email'], properties: [
    new OA\Property(property: 'name', type: 'string', example: 'Maria Silva'),
    new OA\Property(property: 'email', type: 'string', format: 'email', example: 'maria@example.com'),
    new OA\Property(property: 'tax_id', type: 'string', nullable: true, example: '123456789'),
    new OA\Property(property: 'phone', type: 'string', nullable: true, example: '+351 912 345 678'),
    new OA\Property(property: 'status', type: 'string', enum: ['active', 'inactive', 'blocked'], example: 'active'),
    new OA\Property(property: 'notes', type: 'string', nullable: true),
])]
#[OA\Schema(schema: 'Customer', allOf: [
    new OA\Schema(ref: '#/components/schemas/CustomerInput'),
    new OA\Schema(properties: [
        new OA\Property(property: 'id', type: 'integer', example: 1),
        new OA\Property(property: 'created_at', type: 'string', format: 'date-time'),
        new OA\Property(property: 'updated_at', type: 'string', format: 'date-time'),
    ]),
])]
class CustomerResource extends JsonResource
{
    public function toArray($request)
    {
        return [
            'id' => $this->id,
            'name' => $this->name,
            'email' => $this->email,
            'tax_id' => $this->tax_id,
            'phone' => $this->phone,
            'status' => $this->status->value,
            'notes' => $this->notes,
            'created_at' => $this->created_at?->toIso8601String(),
            'updated_at' => $this->updated_at?->toIso8601String(),
        ];
    }
}
