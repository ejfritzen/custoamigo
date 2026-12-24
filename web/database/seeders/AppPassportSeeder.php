<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Laravel\Passport\Client;
use Laravel\Passport\ClientRepository;

/**
 * Cliente "personal access" proprio dos utilizadores do app (provider app_users).
 */
class AppPassportSeeder extends Seeder
{
    public function run()
    {
        if (!Client::where('revoked', false)->where('provider', 'app_users')->exists()) {
            app(ClientRepository::class)->createPersonalAccessGrantClient('CustoAmigo App', 'app_users');
        }
    }
}
