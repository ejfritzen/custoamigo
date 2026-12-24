<?php

namespace App\Http\Middleware;

use App\Enums\UserType;
use Closure;
use Illuminate\Http\Request;

class EnsureUserType
{
    /**
     * Usage: ->middleware('api.type:organization,clinic')
     */
    public function handle(Request $request, Closure $next, string ...$types)
    {
        $user = $request->user('app');
        $allowed = array_map(fn (string $t) => UserType::from($t), $types);

        if (!$user || !$user->isType(...$allowed)) {
            return response()->json(['message' => 'Forbidden'], 403);
        }

        return $next($request);
    }
}
