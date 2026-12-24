<?php

namespace Database\Seeders;

use Encore\Admin\Auth\Database\Permission;
use Encore\Admin\Auth\Database\Role;
use Illuminate\Database\Seeder;

class RolesAssociatePermissions extends Seeder
{
    public function run()
    {
        foreach (config('acl.role-permissions') as $roleSlug => $permissions) {
            Role::where('slug', $roleSlug)->firstOrFail()
                ->permissions()->sync(Permission::whereIn('slug', $permissions)->pluck('id'));
        }
    }
}
