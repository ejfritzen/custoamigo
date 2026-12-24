<?php

namespace App\Http\Controllers\Api\v1;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use OpenApi\Attributes as OA;

class AuthController extends Controller
{
    #[OA\Post(
        path: '/v1/user-login',
        summary: 'Login: devolve um token Bearer',
        tags: ['Auth'],
        requestBody: new OA\RequestBody(required: true, content: new OA\JsonContent(
            required: ['email', 'password'],
            properties: [
                new OA\Property(property: 'email', type: 'string', format: 'email', example: 'admin@example.com'),
                new OA\Property(property: 'password', type: 'string', format: 'password', example: 'admin'),
            ]
        )),
        responses: [
            new OA\Response(response: 200, description: 'Token', content: new OA\JsonContent(properties: [
                new OA\Property(property: 'token_type', type: 'string', example: 'Bearer'),
                new OA\Property(property: 'access_token', type: 'string'),
            ])),
            new OA\Response(response: 401, description: 'Credenciais invalidas'),
            new OA\Response(response: 422, description: 'Dados invalidos'),
        ]
    )]
    public function login(Request $request)
    {
        $credentials = $request->validate(['email' => 'required|email', 'password' => 'required|string']);

        if (!Auth::guard('web')->once($credentials)) {
            return response()->json(['message' => 'Unauthorised'], 401);
        }

        return response()->json([
            'token_type' => 'Bearer',
            'access_token' => Auth::guard('web')->user()->createToken('api')->accessToken,
        ]);
    }
}
