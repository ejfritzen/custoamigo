<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Http\Controllers\Controller;
use App\Http\Requests\Api\ProfileRequest;
use App\Http\Requests\Api\RegisterRequest;
use App\Http\Resources\AppUserResource;
use App\Models\AppUser;
use Illuminate\Auth\Events\PasswordReset;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Password;
use Illuminate\Support\Str;
use OpenApi\Annotations as OA;

class AuthController extends Controller
{
    /**
     * @OA\Post(
     *   path="/v1/auth/register",
     *   tags={"Auth"},
     *   summary="Open sign-up for adopters, organizations (ONG) and clinics",
     *   @OA\RequestBody(required=true, @OA\JsonContent(
     *     required={"name","email","password","password_confirmation","type","accept_terms"},
     *     @OA\Property(property="name", type="string"),
     *     @OA\Property(property="email", type="string", format="email"),
     *     @OA\Property(property="password", type="string", format="password", description="Min 8, letters and numbers"),
     *     @OA\Property(property="password_confirmation", type="string", format="password"),
     *     @OA\Property(property="type", type="string", enum={"adopter","organization","clinic"}),
     *     @OA\Property(property="phone", type="string", nullable=true),
     *     @OA\Property(property="city", type="string", nullable=true),
     *     @OA\Property(property="state", type="string", nullable=true, example="SP"),
     *     @OA\Property(property="accept_terms", type="boolean", example=true)
     *   )),
     *   @OA\Response(response=201, description="Account created, returns token and user"),
     *   @OA\Response(response=422, description="Validation error")
     * )
     */
    public function register(RegisterRequest $request): JsonResponse
    {
        $data = $request->validated();
        unset($data['accept_terms']);

        $user = AppUser::create($data + ['accepted_terms_at' => now()]);

        return $this->tokenResponse($user, 201);
    }

    /**
     * @OA\Post(
     *   path="/v1/auth/login",
     *   tags={"Auth"},
     *   summary="Login with e-mail and password",
     *   @OA\RequestBody(required=true, @OA\JsonContent(
     *     required={"email","password"},
     *     @OA\Property(property="email", type="string", format="email"),
     *     @OA\Property(property="password", type="string", format="password")
     *   )),
     *   @OA\Response(response=200, description="Token and user"),
     *   @OA\Response(response=401, description="Invalid credentials"),
     *   @OA\Response(response=403, description="Account suspended")
     * )
     */
    public function login(Request $request): JsonResponse
    {
        $credentials = $request->validate([
            'email' => 'required|email',
            'password' => 'required|string',
        ]);

        $user = AppUser::where('email', $credentials['email'])->first();

        if (!$user || !Hash::check($credentials['password'], $user->password)) {
            return response()->json(['message' => 'Invalid credentials'], 401);
        }

        if (!$user->active) {
            return response()->json(['message' => 'Account suspended'], 403);
        }

        return $this->tokenResponse($user);
    }

    /**
     * @OA\Post(
     *   path="/v1/auth/logout",
     *   tags={"Auth"},
     *   summary="Revoke the current token",
     *   security={{"bearerAuth":{}}},
     *   @OA\Response(response=200, description="Logged out")
     * )
     */
    public function logout(Request $request): JsonResponse
    {
        $request->user('app')->token()->revoke();

        return response()->json(['message' => 'Logged out']);
    }

    /**
     * @OA\Get(
     *   path="/v1/auth/me",
     *   tags={"Auth"},
     *   summary="Current user",
     *   security={{"bearerAuth":{}}},
     *   @OA\Response(response=200, description="User"),
     *   @OA\Response(response=401, description="Unauthenticated")
     * )
     */
    public function me(Request $request): AppUserResource
    {
        return new AppUserResource($request->user('app'));
    }

    /**
     * @OA\Patch(
     *   path="/v1/auth/me",
     *   tags={"Auth"},
     *   summary="Update own profile (changing the password needs current_password)",
     *   security={{"bearerAuth":{}}},
     *   @OA\RequestBody(required=true, @OA\JsonContent(
     *     @OA\Property(property="name", type="string"),
     *     @OA\Property(property="email", type="string", format="email"),
     *     @OA\Property(property="phone", type="string", nullable=true),
     *     @OA\Property(property="city", type="string", nullable=true),
     *     @OA\Property(property="state", type="string", nullable=true),
     *     @OA\Property(property="current_password", type="string", format="password"),
     *     @OA\Property(property="password", type="string", format="password"),
     *     @OA\Property(property="password_confirmation", type="string", format="password")
     *   )),
     *   @OA\Response(response=200, description="Updated user"),
     *   @OA\Response(response=422, description="Validation error")
     * )
     */
    public function updateMe(ProfileRequest $request): AppUserResource
    {
        $user = $request->user('app');
        $user->update($request->safe()->except(['current_password', 'password_confirmation']));

        return new AppUserResource($user->refresh());
    }

    /**
     * @OA\Post(
     *   path="/v1/auth/forgot-password",
     *   tags={"Auth"},
     *   summary="Send the password reset token by e-mail",
     *   @OA\RequestBody(required=true, @OA\JsonContent(required={"email"},
     *     @OA\Property(property="email", type="string", format="email"))),
     *   @OA\Response(response=200, description="Always 200, to not reveal which e-mails exist")
     * )
     */
    public function forgotPassword(Request $request): JsonResponse
    {
        $request->validate(['email' => 'required|email']);
        Password::broker('app_users')->sendResetLink($request->only('email'));

        return response()->json(['message' => 'If the e-mail exists, a reset link was sent']);
    }

    /**
     * @OA\Post(
     *   path="/v1/auth/reset-password",
     *   tags={"Auth"},
     *   summary="Set a new password using the token received by e-mail",
     *   @OA\RequestBody(required=true, @OA\JsonContent(
     *     required={"token","email","password","password_confirmation"},
     *     @OA\Property(property="token", type="string"),
     *     @OA\Property(property="email", type="string", format="email"),
     *     @OA\Property(property="password", type="string", format="password"),
     *     @OA\Property(property="password_confirmation", type="string", format="password")
     *   )),
     *   @OA\Response(response=200, description="Password changed"),
     *   @OA\Response(response=422, description="Invalid token or password")
     * )
     */
    public function resetPassword(Request $request): JsonResponse
    {
        $data = $request->validate([
            'token' => 'required|string',
            'email' => 'required|email',
            'password' => ['required', 'confirmed', \Illuminate\Validation\Rules\Password::min(8)->letters()->numbers()],
        ]);

        $status = Password::broker('app_users')->reset($data, function (AppUser $user, string $password) {
            $user->forceFill(['password' => $password, 'remember_token' => Str::random(60)])->save();
            $user->tokens()->update(['revoked' => true]);
            event(new PasswordReset($user));
        });

        if ($status !== Password::PASSWORD_RESET) {
            return response()->json(['message' => __($status)], 422);
        }

        return response()->json(['message' => 'Password changed']);
    }

    private function tokenResponse(AppUser $user, int $status = 200): JsonResponse
    {
        $token = $user->createToken('api');

        return response()->json([
            'token_type' => 'Bearer',
            'access_token' => $token->accessToken,
            'expires_at' => $token->token->expires_at,
            'user' => new AppUserResource($user),
        ], $status);
    }
}
