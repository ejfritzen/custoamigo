<?php

namespace Database\Seeders;

use App\Models\Administrator;
use Encore\Admin\Auth\Database\Role;
use Illuminate\Database\Seeder;

/**
 * Utilizadores de exemplo, um por papel, para testar o ACL (so com IMPORT_DEMO_DATA=true).
 */
class UsersTableSeeder extends Seeder
{
    private const USERS = [
        ['username' => 'manager', 'email' => 'manager@example.com', 'name' => 'Manager', 'role' => 'manager'],
        ['username' => 'operator', 'email' => 'operator@example.com', 'name' => 'Operator', 'role' => 'operator'],
    ];

    public function run()
    {
        foreach (self::USERS as $user) {
            $admin = Administrator::firstOrCreate(
                ['username' => $user['username']],
                ['email' => $user['email'], 'name' => $user['name'], 'password' => bcrypt('secret123')]
            );

            $admin->roles()->syncWithoutDetaching(Role::where('slug', $user['role'])->pluck('id'));
        }
    }
}
