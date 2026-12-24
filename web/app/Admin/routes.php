<?php

use Encore\Admin\Facades\Admin;
use Illuminate\Routing\Router;

Admin::routes();

// publico, como o /api-docs: o item de menu aponta para aqui
Route::redirect(config('admin.route.prefix') . '/api-docs', '/api-docs')->middleware('web');

Route::group([
    'prefix'     => config('admin.route.prefix'),
    'namespace'  => config('admin.route.namespace'),
    'middleware' => config('admin.route.middleware'),
    'as'         => config('admin.route.prefix') . '.',
], function (Router $router) {
    $router->get('/', 'HomeController@index')->name('home');
    $router->resource('auth/users', 'UserController');

    $router->get('environment', 'EnvironmentController@index')->name('environment');

    $router->resource('scheduled-tasks', 'ScheduledTaskController');
    $router->get('scheduled-task-runs', 'ScheduledTaskRunController@index');

    // novos controlos: adicionar aqui e em config/acl.php
    $router->resource('app-users', 'AppUserController');
    $router->resource('organizations', 'OrganizationController');
    $router->resource('animals', 'AnimalController');
    $router->resource('clinics', 'ClinicController');

    $router->resource('customers', 'CustomerController');

    $router->get('passport/clients', 'PassportClientController@index');
    $router->get('passport/clients/create', 'PassportClientController@create');
    $router->post('passport/clients', 'PassportClientController@store');
    $router->get('passport/tokens', 'PassportTokenController@index');
    $router->get('passport/tokens/create', 'PassportTokenController@create');
    $router->post('passport/tokens', 'PassportTokenController@store');
});
