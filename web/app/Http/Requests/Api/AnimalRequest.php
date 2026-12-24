<?php

namespace App\Http\Requests\Api;

use App\Enums\AnimalSex;
use App\Enums\AnimalSize;
use App\Enums\Species;
use Illuminate\Foundation\Http\FormRequest;
use Illuminate\Validation\Rule;

class AnimalRequest extends FormRequest
{
    public const MAX_PHOTOS = 8;

    public function authorize(): bool
    {
        return true;
    }

    public function rules(): array
    {
        $required = $this->isMethod('POST') && !$this->route('id') ? 'required' : 'sometimes';

        return [
            'name' => [$required, 'string', 'max:255'],
            'species' => [$required, Rule::enum(Species::class)],
            'sex' => ['sometimes', Rule::enum(AnimalSex::class)],
            'size' => ['nullable', Rule::enum(AnimalSize::class)],
            'age_months' => ['nullable', 'integer', 'between:0,360'],
            'breed' => ['nullable', 'string', 'max:255'],
            'color' => ['nullable', 'string', 'max:255'],
            'description' => ['nullable', 'string', 'max:5000'],
            'temperament' => ['nullable', 'string', 'max:2000'],
            'vaccinated' => ['sometimes', 'boolean'],
            'neutered' => ['sometimes', 'boolean'],
            'dewormed' => ['sometimes', 'boolean'],
            'good_with_kids' => ['nullable', 'boolean'],
            'good_with_dogs' => ['nullable', 'boolean'],
            'good_with_cats' => ['nullable', 'boolean'],
            'special_needs' => ['nullable', 'string', 'max:2000'],
            'photos' => ['sometimes', 'array', 'max:'.self::MAX_PHOTOS],
            'photos.*' => ['image', 'mimes:jpg,jpeg,png,webp', 'max:8192'],
        ];
    }
}
