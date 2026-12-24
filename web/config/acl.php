<?php

/*
 * Ficheiro unico de controlo de acesso: papeis, permissoes e menu.
 * Depois de alterar: php artisan db:seed (pode correr varias vezes).
 */
return [

    'roles' => [
        'administrator' => 'Administrator',
        'manager' => 'Manager',
        'operator' => 'Operator',
    ],

    // slug => [nome, metodos HTTP (vazio = todos), caminhos relativos a /admin]
    'permissions' => [
        'all-permission' => ['All permission', '', '*'],
        'dashboard' => ['Dashboard', 'GET', '/'],
        'auth.login' => ['Login', '', "/auth/login\r\n/auth/logout"],
        'auth.setting' => ['User setting', 'GET,PUT', '/auth/setting'],
        'auth.management' => ['Auth management', '', "/auth/users*\r\n/auth/roles*\r\n/auth/permissions*\r\n/auth/menu*\r\n/auth/logs*"],
        'customers' => ['Customers', '', '/customers*'],
        'organizations' => ['Organizations', '', '/organizations*'],
        'animals' => ['Animals', '', '/animals*'],
        'clinics' => ['Clinics', '', '/clinics*'],
        'app-users' => ['App users', '', '/app-users*'],
    ],

    'role-permissions' => [
        'administrator' => ['all-permission'],
        'manager' => ['dashboard', 'auth.login', 'auth.setting', 'auth.management', 'customers', 'organizations', 'animals', 'clinics', 'app-users'],
        'operator' => ['dashboard', 'auth.login', 'auth.setting'],
    ],

    // 'roles' vazio = visivel para todos
    'menu' => [
        ['slug' => 'root-dashboard', 'title' => 'Dashboard', 'icon' => 'fa-bar-chart', 'uri' => '/'],
        ['slug' => 'root-entities', 'title' => 'Entities', 'icon' => 'fa-cubes', 'uri' => '', 'roles' => ['administrator', 'manager'], 'children' => [
            ['slug' => 'list-organizations', 'title' => 'Organizations', 'icon' => 'fa-heart', 'uri' => 'organizations'],
            ['slug' => 'list-animals', 'title' => 'Animals', 'icon' => 'fa-paw', 'uri' => 'animals'],
            ['slug' => 'list-clinics', 'title' => 'Clinics', 'icon' => 'fa-medkit', 'uri' => 'clinics'],
            ['slug' => 'list-app-users', 'title' => 'App users', 'icon' => 'fa-users', 'uri' => 'app-users'],
        ]],
        ['slug' => 'root-admin', 'title' => 'Admin', 'icon' => 'fa-tasks', 'uri' => '', 'roles' => ['administrator', 'manager'], 'children' => [
            ['slug' => 'list-users', 'title' => 'Users', 'icon' => 'fa-users', 'uri' => 'auth/users'],
            ['slug' => 'list-roles', 'title' => 'Roles', 'icon' => 'fa-user', 'uri' => 'auth/roles'],
            ['slug' => 'list-permissions', 'title' => 'Permission', 'icon' => 'fa-ban', 'uri' => 'auth/permissions'],
            ['slug' => 'list-menu', 'title' => 'Menu', 'icon' => 'fa-bars', 'uri' => 'auth/menu'],
            ['slug' => 'list-operation-log', 'title' => 'Operation log', 'icon' => 'fa-history', 'uri' => 'auth/logs'],
            ['slug' => 'list-passport-clients', 'title' => 'OAuth Clients', 'icon' => 'fa-key', 'uri' => 'passport/clients', 'roles' => ['administrator']],
            ['slug' => 'list-passport-tokens', 'title' => 'API Tokens', 'icon' => 'fa-ticket', 'uri' => 'passport/tokens', 'roles' => ['administrator']],
        ]],
        ['slug' => 'root-tools', 'title' => 'Tools', 'icon' => 'fa-wrench', 'uri' => '', 'roles' => ['administrator'], 'children' => [
            ['slug' => 'list-config', 'title' => 'Config', 'icon' => 'fa-toggle-on', 'uri' => 'config'],
            ['slug' => 'list-logs', 'title' => 'Logs', 'icon' => 'fa-database', 'uri' => 'logs'],
            ['slug' => 'list-scheduled-tasks', 'title' => 'Scheduled Tasks', 'icon' => 'fa-clock-o', 'uri' => 'scheduled-tasks'],
            ['slug' => 'list-scheduling', 'title' => 'Scheduling', 'icon' => 'fa-calendar', 'uri' => 'scheduling'],
            ['slug' => 'list-environment', 'title' => 'Environment', 'icon' => 'fa-envira', 'uri' => 'environment'],
            ['slug' => 'list-api-docs', 'title' => 'API Docs', 'icon' => 'fa-book', 'uri' => 'api-docs'],
            ['slug' => 'list-api-tester', 'title' => 'API Tester', 'icon' => 'fa-sliders', 'uri' => 'api-tester'],
        ]],
    ],
];
