<?php

use App\Enums\UserType;

return [
    UserType::class => [
        UserType::Adopter->value => 'Adopter',
        UserType::Organization->value => 'Organization / shelter',
        UserType::Clinic->value => 'Veterinary clinic',
    ],
    App\Enums\ModerationStatus::class => [
        App\Enums\ModerationStatus::Pending->value => 'Pending',
        App\Enums\ModerationStatus::Approved->value => 'Approved',
        App\Enums\ModerationStatus::Rejected->value => 'Rejected',
    ],
    App\Enums\Species::class => [
        App\Enums\Species::Dog->value => 'Dog',
        App\Enums\Species::Cat->value => 'Cat',
        App\Enums\Species::Other->value => 'Other',
    ],
    App\Enums\AnimalSex::class => [
        App\Enums\AnimalSex::Female->value => 'Female',
        App\Enums\AnimalSex::Male->value => 'Male',
        App\Enums\AnimalSex::Unknown->value => 'Unknown',
    ],
    App\Enums\AnimalSize::class => [
        App\Enums\AnimalSize::Small->value => 'Small',
        App\Enums\AnimalSize::Medium->value => 'Medium',
        App\Enums\AnimalSize::Large->value => 'Large',
    ],
    App\Enums\AnimalStatus::class => [
        App\Enums\AnimalStatus::Pending->value => 'Pending approval',
        App\Enums\AnimalStatus::Available->value => 'Available',
        App\Enums\AnimalStatus::InProcess->value => 'In adoption process',
        App\Enums\AnimalStatus::Adopted->value => 'Adopted',
        App\Enums\AnimalStatus::Archived->value => 'Archived',
    ],
];
