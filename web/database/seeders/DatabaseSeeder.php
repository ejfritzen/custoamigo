<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;

/**
 * Todos os seeders podem correr varias vezes. Usar sempre: php artisan db:seed
 */
class DatabaseSeeder extends Seeder
{
    public function run()
    {
        $acl = [
            RolesSeeder::class,
            PermissionsSeeder::class,
            RolesAssociatePermissions::class,
            MenusSeeder::class,
        ];

        // UPDATE_ACL=true: so papeis, permissoes e menu (util em servidor ja instalado)
        if (config('base.update_acl')) {
            $this->call($acl);

            return;
        }

        $this->call([...$acl, AdminTablesSeeder::class, PassportSeeder::class, AppPassportSeeder::class, ScheduledTasksSeeder::class]);

        if (config('base.import_demo_data')) {
            $this->call([UsersTableSeeder::class, CustomersTableSeeder::class, CustoAmigoDemoSeeder::class]);
        }
    }
}
