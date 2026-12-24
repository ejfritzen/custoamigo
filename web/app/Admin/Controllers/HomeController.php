<?php

namespace App\Admin\Controllers;

use App\Enums\AnimalStatus;
use App\Enums\ModerationStatus;
use App\Http\Controllers\Controller;
use App\Models\Animal;
use App\Models\Clinic;
use App\Models\Organization;
use App\Models\AppUser;
use Encore\Admin\Layout\Content;
use Encore\Admin\Layout\Row;
use Encore\Admin\Widgets\InfoBox;

/**
 * Control panel for the master operator: what is waiting for approval and the totals.
 */
class HomeController extends Controller
{
    private const T = 'custoamigo.dashboard';

    public function index(Content $content)
    {
        $pending = ModerationStatus::Pending->value;
        $prefix = config('admin.route.prefix');

        $box = fn (string $key, string $icon, string $color, string $url, int $count) => new InfoBox(
            trans(self::T.'.'.$key), $icon, $color, url("/{$prefix}/{$url}"), (string) $count
        );

        return $content
            ->title(trans(self::T.'.title'))
            ->description(trans(self::T.'.description'))
            ->row(function (Row $row) use ($box, $pending) {
                $row->column(3, $box('pending_organizations', 'heart', 'yellow',
                    'organizations?status='.$pending, Organization::where('status', $pending)->count()));
                $row->column(3, $box('pending_animals', 'paw', 'yellow',
                    'animals?status='.AnimalStatus::Pending->value, Animal::where('status', AnimalStatus::Pending->value)->count()));
                $row->column(3, $box('pending_clinics', 'medkit', 'yellow',
                    'clinics?status='.$pending, Clinic::where('status', $pending)->count()));
                $row->column(3, $box('suspended_users', 'ban', 'red',
                    'app-users?active=0', AppUser::where('active', false)->count()));
            })
            ->row(function (Row $row) use ($box) {
                $row->column(3, $box('available_animals', 'paw', 'green',
                    'animals?status='.AnimalStatus::Available->value, Animal::where('status', AnimalStatus::Available->value)->count()));
                $row->column(3, $box('organizations', 'heart', 'aqua',
                    'organizations', Organization::approved()->count()));
                $row->column(3, $box('clinics', 'medkit', 'aqua',
                    'clinics', Clinic::approved()->count()));
                $row->column(3, $box('users', 'users', 'blue',
                    'app-users', AppUser::count()));
            });
    }
}
