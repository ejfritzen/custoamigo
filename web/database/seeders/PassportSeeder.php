<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Laravel\Passport\Client;
use Laravel\Passport\ClientRepository;

/**
 * O login da API emite tokens pessoais, que exigem um cliente do tipo "personal access".
 */
class PassportSeeder extends Seeder
{
    public function run()
    {
        $exists = Client::where('revoked', false)->get()
            ->contains(fn (Client $client) => $client->hasGrantType('personal_access'));

        if (!$exists) {
            app(ClientRepository::class)->createPersonalAccessGrantClient('Personal Access Client', 'users');
        }
    }
}
