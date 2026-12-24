<?php

namespace App\Observers;

use Encore\Admin\Auth\Database\Menu;
use Illuminate\Support\Str;

class AdminMenuObserver
{
    /**
     * Handle the Menu "created" event.
     *
     * @param  Encore\Admin\Auth\Database\Menu;  $Menu
     * @return void
     */
    public function created(Menu $menu)
    {
        if ($menu->slug) {
            return;
        }

        $menu->slug = $menu->parent_id == 0
            ? 'root-' . Str::slug($menu->title)
            : 'list-' . Str::slug($menu->title);

        $menu->saveQuietly(); // evita loop de observer
    }
    /**
     * Handle the Menu "updated" event.
     *
     * @param  Encore\Admin\Auth\Database\Menu;  $Menu
     * @return void
     */
    public function updated(Menu $Menu)
    {
        //
    }

    /**
     * Handle the Menu "deleted" event.
     *
     * @param  Encore\Admin\Auth\Database\Menu;  $Menu
     * @return void
     */
    public function deleted(Menu $Menu)
    {

    }

    /**
     * Handle the Menu "restored" event.
     *
     * @param  Encore\Admin\Auth\Database\Menu;  $Menu
     * @return void
     */
    public function restored(Menu $Menu)
    {
        //
    }

    /**
     * Handle the Menu "force deleted" event.
     *
     * @param  Encore\Admin\Auth\Database\Menu;  $Menu
     * @return void
     */
    public function forceDeleted(Menu $Menu)
    {
        //
    }
}
