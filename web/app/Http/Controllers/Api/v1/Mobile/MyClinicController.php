<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Http\Controllers\Controller;
use App\Http\Requests\Api\ClinicRequest;
use App\Http\Resources\ClinicResource;
use App\Models\Clinic;
use App\Support\ImageStorage;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use OpenApi\Annotations as OA;

class MyClinicController extends Controller
{
    /**
     * @OA\Get(
     *   path="/v1/my/clinic",
     *   tags={"My clinic"},
     *   summary="Own clinic profile with approval status (user type: clinic)",
     *   security={{"bearerAuth":{}}},
     *   @OA\Response(response=200, description="Clinic, or data null when not created yet")
     * )
     */
    public function show(Request $request): JsonResponse
    {
        $clinic = $request->user('app')->clinic;

        return response()->json(['data' => $clinic ? (new ClinicResource($clinic))->resolve($request) : null]);
    }

    /**
     * @OA\Post(
     *   path="/v1/my/clinic",
     *   tags={"My clinic"},
     *   summary="Create or update the own clinic profile (multipart, optional logo). New clinics wait for admin approval.",
     *   security={{"bearerAuth":{}}},
     *   @OA\RequestBody(@OA\MediaType(mediaType="multipart/form-data", @OA\Schema(
     *     @OA\Property(property="name", type="string"),
     *     @OA\Property(property="description", type="string"),
     *     @OA\Property(property="document", type="string"),
     *     @OA\Property(property="crmv", type="string"),
     *     @OA\Property(property="phone", type="string"),
     *     @OA\Property(property="whatsapp", type="string"),
     *     @OA\Property(property="email", type="string"),
     *     @OA\Property(property="address", type="string"),
     *     @OA\Property(property="city", type="string"),
     *     @OA\Property(property="state", type="string", example="RS"),
     *     @OA\Property(property="lat", type="number"),
     *     @OA\Property(property="lng", type="number"),
     *     @OA\Property(property="opening_hours", type="string"),
     *     @OA\Property(property="services", type="string"),
     *     @OA\Property(property="emergency_24h", type="boolean"),
     *     @OA\Property(property="social_price", type="boolean"),
     *     @OA\Property(property="logo", type="string", format="binary")
     *   ))),
     *   @OA\Response(response=200, description="Saved"),
     *   @OA\Response(response=422, description="Validation error")
     * )
     */
    public function save(ClinicRequest $request): ClinicResource
    {
        $user = $request->user('app');
        $data = $request->safe()->except('logo');
        $clinic = $user->clinic ?? new Clinic(['user_id' => $user->id]);

        if ($request->hasFile('logo')) {
            ImageStorage::delete($clinic->logo_path);
            $data['logo_path'] = ImageStorage::store($request->file('logo'), 'clinics')['path'];
        }

        if ($clinic->exists && $clinic->status->value === 'approved'
            && collect(['name', 'document', 'crmv'])->contains(fn ($f) => isset($data[$f]) && $data[$f] !== $clinic->{$f})) {
            $data['status'] = 'pending';
        }

        $clinic->fill($data)->save();

        return new ClinicResource($clinic->refresh());
    }
}
