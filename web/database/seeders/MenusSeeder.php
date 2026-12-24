<?php

namespace Database\Seeders;

use Encore\Admin\Auth\Database\Menu;
use Encore\Admin\Auth\Database\Role;
use Illuminate\Database\Seeder;

class MenusSeeder extends Seeder
{
    public function run()
    {
        $this->menu(config('acl.menu'), 0);
    }

    private function menu(array $items, int $parentId)
    {
        foreach ($items as $order => $item) {
            $menu = Menu::where('slug', $item['slug'])->first() ?: new Menu();
            $menu->forceFill([
                'slug' => $item['slug'],
                'parent_id' => $parentId,
                'order' => $order + 1,
                'title' => $item['title'],
                'icon' => $item['icon'],
                'uri' => $item['uri'],
            ])->save();

            $menu->roles()->sync(Role::whereIn('slug', $item['roles'] ?? [])->pluck('id'));

            $this->menu($item['children'] ?? [], $menu->id);
        }
    }
}
