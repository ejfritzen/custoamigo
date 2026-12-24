<?php

namespace Database\Seeders;

use App\Models\Administrator;
use Encore\Admin\Auth\Database\Role;
use Illuminate\Database\Seeder;

/**
 * Cria o administrador (ADMIN_* no .env). Nao altera a senha de um utilizador que ja exista.
 */
class AdminTablesSeeder extends Seeder
{
    public function run()
    {
        $config = config('base.admin_user');

        $admin = Administrator::firstOrCreate(
            ['username' => $config['username']],
            ['email' => $config['email'], 'name' => 'Administrator', 'password' => bcrypt($config['password'])]
        );

        $admin->roles()->syncWithoutDetaching(Role::where('slug', 'administrator')->pluck('id'));
    }
}
