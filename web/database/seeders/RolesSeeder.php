<?php

namespace Database\Seeders;

use Encore\Admin\Auth\Database\Role;
use Illuminate\Database\Seeder;

class RolesSeeder extends Seeder
{
    public function run()
    {
        foreach (config('acl.roles') as $slug => $name) {
            Role::updateOrCreate(['slug' => $slug], ['name' => $name]);
        }
    }
}
