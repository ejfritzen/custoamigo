<?php

use Encore\Admin\Admin;
use Encore\Admin\Form;

Form::forget(['map', 'editor']);
app('view')->prependNamespace('admin', resource_path('views/admin/laravel-admin'));
Admin::favicon(config('admin.fav-icon'));
