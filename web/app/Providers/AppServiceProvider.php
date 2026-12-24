<?php

namespace App\Providers;

use App\Models\Administrator;
use App\Observers\AdminMenuObserver;
use App\Observers\UserObserver;
use Encore\Admin\Auth\Database\Menu;
use Encore\Admin\Config\Config;
use Illuminate\Pagination\Paginator;
use Illuminate\Support\Facades\Schema;
use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    public function register()
    {
        //
    }

    public function boot()
    {
        Paginator::useBootstrap();
        Administrator::observe(UserObserver::class);
        Menu::observe(AdminMenuObserver::class);

        try {
            if (Schema::hasTable(config('admin.extensions.config.table', 'admin_config'))) {
                Config::load();
            }
        } catch (\Throwable $e) {
            // sem banco (ex.: package:discover)
        }
    }
}
