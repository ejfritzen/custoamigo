<?php

namespace Database\Seeders;

use Encore\Admin\Auth\Database\Permission;
use Illuminate\Database\Seeder;

class PermissionsSeeder extends Seeder
{
    public function run()
    {
        foreach (config('acl.permissions') as $slug => [$name, $methods, $path]) {
            Permission::updateOrCreate(['slug' => $slug], ['name' => $name, 'http_method' => $methods, 'http_path' => $path]);
        }
    }
}
