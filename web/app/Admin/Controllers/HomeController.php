<?php

namespace App\Admin\Controllers;

use App\Enums\CustomerStatus;
use App\Http\Controllers\Controller;
use App\Models\Administrator;
use App\Models\Customer;
use Encore\Admin\Layout\Content;
use Encore\Admin\Layout\Row;
use Encore\Admin\Widgets\InfoBox;

class HomeController extends Controller
{
    public function index(Content $content)
    {
        return $content
            ->header('Dashboard')
            ->description(config('app.name'))
            ->row(function (Row $row) {
                $customers = fn (CustomerStatus $status) => Customer::where('status', $status->value)->count();
                $statuses = CustomerStatus::options();

                $cards = [
                    [trans('base.customers.title'), 'users', admin_url('customers'), Customer::count()],
                    [$statuses['active'], 'check-circle', admin_url('customers?status=active'), $customers(CustomerStatus::Active)],
                    [$statuses['blocked'], 'ban', admin_url('customers?status=blocked'), $customers(CustomerStatus::Blocked)],
                    [trans('admin.menu_titles.users'), 'user', admin_url('auth/users'), Administrator::count()],
                ];

                foreach ($cards as [$title, $icon, $link, $total]) {
                    $row->column(3, new InfoBox($title, $icon, 'aqua', $link, $total));
                }
            });
    }
}
