<?php

use App\Enums\UserType;

return [
    UserType::class => [
        UserType::Adopter->value => 'Adoptante',
        UserType::Organization->value => 'Organización / refugio',
        UserType::Clinic->value => 'Clínica veterinaria',
    ],
    App\Enums\ModerationStatus::class => [
        App\Enums\ModerationStatus::Pending->value => 'Pendiente',
        App\Enums\ModerationStatus::Approved->value => 'Aprobado',
        App\Enums\ModerationStatus::Rejected->value => 'Rechazado',
    ],
    App\Enums\Species::class => [
        App\Enums\Species::Dog->value => 'Perro',
        App\Enums\Species::Cat->value => 'Gato',
        App\Enums\Species::Other->value => 'Otro',
    ],
    App\Enums\AnimalSex::class => [
        App\Enums\AnimalSex::Female->value => 'Hembra',
        App\Enums\AnimalSex::Male->value => 'Macho',
        App\Enums\AnimalSex::Unknown->value => 'Desconocido',
    ],
    App\Enums\AnimalSize::class => [
        App\Enums\AnimalSize::Small->value => 'Pequeño',
        App\Enums\AnimalSize::Medium->value => 'Mediano',
        App\Enums\AnimalSize::Large->value => 'Grande',
    ],
    App\Enums\AnimalStatus::class => [
        App\Enums\AnimalStatus::Pending->value => 'Pendiente de aprobación',
        App\Enums\AnimalStatus::Available->value => 'Disponible',
        App\Enums\AnimalStatus::InProcess->value => 'En proceso de adopción',
        App\Enums\AnimalStatus::Adopted->value => 'Adoptado',
        App\Enums\AnimalStatus::Archived->value => 'Archivado',
    ],
];
