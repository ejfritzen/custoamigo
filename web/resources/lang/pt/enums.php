<?php

use App\Enums\UserType;

return [
    UserType::class => [
        UserType::Adopter->value => 'Adotante',
        UserType::Organization->value => 'ONG / abrigo',
        UserType::Clinic->value => 'Clínica veterinária',
    ],
    App\Enums\ModerationStatus::class => [
        App\Enums\ModerationStatus::Pending->value => 'Pendente',
        App\Enums\ModerationStatus::Approved->value => 'Aprovado',
        App\Enums\ModerationStatus::Rejected->value => 'Rejeitado',
    ],
    App\Enums\Species::class => [
        App\Enums\Species::Dog->value => 'Cachorro',
        App\Enums\Species::Cat->value => 'Gato',
        App\Enums\Species::Other->value => 'Outro',
    ],
    App\Enums\AnimalSex::class => [
        App\Enums\AnimalSex::Female->value => 'Fêmea',
        App\Enums\AnimalSex::Male->value => 'Macho',
        App\Enums\AnimalSex::Unknown->value => 'Não informado',
    ],
    App\Enums\AnimalSize::class => [
        App\Enums\AnimalSize::Small->value => 'Pequeno',
        App\Enums\AnimalSize::Medium->value => 'Médio',
        App\Enums\AnimalSize::Large->value => 'Grande',
    ],
    App\Enums\AnimalStatus::class => [
        App\Enums\AnimalStatus::Pending->value => 'Aguardando aprovação',
        App\Enums\AnimalStatus::Available->value => 'Disponível',
        App\Enums\AnimalStatus::InProcess->value => 'Em processo de adoção',
        App\Enums\AnimalStatus::Adopted->value => 'Adotado',
        App\Enums\AnimalStatus::Archived->value => 'Arquivado',
    ],
];
