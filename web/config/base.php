<?php

return [
    'version' => env('APP_VERSION', '1.0.0'),
    'company' => [
        'name' => env('COMPANY_NAME', 'Admin Base'),
        'description' => env('COMPANY_DESCRIPTION', ''),
    ],
    'update_acl' => env('UPDATE_ACL', false),
    'import_demo_data' => env('IMPORT_DEMO_DATA', false),
    'mail_welcome' => env('MAIL_WELCOME_ENABLED', false),
    'api_max_attempts' => env('API_MAX_ATTEMPTS', 120),
    'admin_user' => [
        'username' => env('ADMIN_USERNAME', 'admin'),
        'email' => env('ADMIN_EMAIL', 'admin@example.com'),
        'password' => env('ADMIN_PASSWORD', 'admin'),
    ],
];
