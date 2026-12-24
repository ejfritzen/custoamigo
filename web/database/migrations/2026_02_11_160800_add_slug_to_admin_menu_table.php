<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;
use Encore\Admin\Auth\Database\Menu;

class AddSlugToAdminMenuTable extends Migration
{
    /**
     * Run the migrations.
     *
     * @return void
     */
    public function up()
    {

        Schema::table('admin_menu', function (Blueprint $table) {
            $table->string('slug')->nullable();
        });

        Menu::whereNull('slug')
            ->where('parent_id', 0)
            ->get()
            ->each(function ($menu) {
                $menu->slug = 'root-' . Str::slug($menu->title);
                $menu->save();
            });

        Menu::whereNull('slug')
            ->where('parent_id', '<>', 0)
            ->get()
            ->each(function ($menu) {
                $menu->slug = 'list-' . Str::slug($menu->title);
                $menu->save();
            });
        Schema::table('admin_menu', function (Blueprint $table) {
            $table->unique('slug');
        });
    }

    /**
     * Reverse the migrations.
     *
     * @return void
     */
    public function down()
    {
        Schema::table('admin_menu', function (Blueprint $table) {
            $table->dropColumn('slug');
        });
    }
}
