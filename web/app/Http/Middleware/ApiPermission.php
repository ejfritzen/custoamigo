<?php

namespace App\Http\Middleware;

use App\Models\Administrator;
use Closure;
use Illuminate\Http\Request;

/**
 * A API usa as mesmas permissoes do painel: um token so acede ao que o utilizador pode ver no admin.
 */
class ApiPermission
{
    public function handle(Request $request, Closure $next, string $permission)
    {
        $admin = Administrator::find($request->user()->id);

        abort_unless($admin && ($admin->isAdministrator() || $admin->can($permission)), 403, 'Forbidden.');

        return $next($request);
    }
}
