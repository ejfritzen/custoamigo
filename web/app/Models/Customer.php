<?php

namespace App\Models;

use App\Enums\CustomerStatus;
use Encore\Admin\Traits\DefaultDatetimeFormat;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\SoftDeletes;
use Illuminate\Validation\Rule;

class Customer extends Model
{
    use DefaultDatetimeFormat, SoftDeletes;

    protected $fillable = ['name', 'email', 'tax_id', 'phone', 'status', 'notes'];

    protected $casts = ['status' => CustomerStatus::class];

    /**
     * Regras partilhadas pelo painel e pela API.
     */
    public static function rules($id = null, bool $partial = false): array
    {
        $required = $partial ? 'sometimes|required' : 'required';

        return [
            'name' => "$required|string|max:255",
            'email' => [
                ...explode('|', $required),
                'email',
                'max:255',
                Rule::unique('customers', 'email')->ignore($id)->whereNull('deleted_at'),
            ],
            'tax_id' => 'nullable|string|max:30',
            'phone' => 'nullable|string|max:30',
            'status' => ['sometimes', 'required', Rule::enum(CustomerStatus::class)],
            'notes' => 'nullable|string|max:5000',
        ];
    }
}
