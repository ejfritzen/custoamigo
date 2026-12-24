<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Http\Controllers\Controller;
use App\Http\Requests\Api\OrganizationRequest;
use App\Http\Resources\OrganizationResource;
use App\Models\Organization;
use App\Support\ImageStorage;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use OpenApi\Annotations as OA;

class MyOrganizationController extends Controller
{
    /**
     * @OA\Get(
     *   path="/v1/my/organization",
     *   tags={"My ONG"},
     *   summary="Own ONG profile, with contact data and approval status (user type: organization)",
     *   security={{"bearerAuth":{}}},
     *   @OA\Response(response=200, description="ONG, or data null when not created yet")
     * )
     */
    public function show(Request $request): JsonResponse
    {
        $org = $request->user('app')->organization;

        return response()->json(['data' => $org ? (new OrganizationResource($org))->resolve($request) : null]);
    }

    /**
     * @OA\Post(
     *   path="/v1/my/organization",
     *   tags={"My ONG"},
     *   summary="Create or update the own ONG profile (multipart, optional logo). New ONGs wait for admin approval.",
     *   security={{"bearerAuth":{}}},
     *   @OA\RequestBody(@OA\MediaType(mediaType="multipart/form-data", @OA\Schema(
     *     @OA\Property(property="name", type="string"),
     *     @OA\Property(property="description", type="string"),
     *     @OA\Property(property="document", type="string", description="CNPJ"),
     *     @OA\Property(property="email", type="string"),
     *     @OA\Property(property="phone", type="string"),
     *     @OA\Property(property="whatsapp", type="string"),
     *     @OA\Property(property="pix_key", type="string"),
     *     @OA\Property(property="website", type="string"),
     *     @OA\Property(property="instagram", type="string"),
     *     @OA\Property(property="address", type="string"),
     *     @OA\Property(property="city", type="string"),
     *     @OA\Property(property="state", type="string", example="RS"),
     *     @OA\Property(property="lat", type="number"),
     *     @OA\Property(property="lng", type="number"),
     *     @OA\Property(property="logo", type="string", format="binary")
     *   ))),
     *   @OA\Response(response=200, description="Saved"),
     *   @OA\Response(response=422, description="Validation error")
     * )
     */
    public function save(OrganizationRequest $request): OrganizationResource
    {
        $user = $request->user('app');
        $data = $request->safe()->except('logo');
        $org = $user->organization ?? new Organization(['user_id' => $user->id]);

        if ($request->hasFile('logo')) {
            ImageStorage::delete($org->logo_path);
            $data['logo_path'] = ImageStorage::store($request->file('logo'), 'organizations')['path'];
        }

        // Identity changes send the profile back to the moderation queue.
        if ($org->exists && $org->isApproved() && collect(['name', 'document'])->contains(fn ($f) => isset($data[$f]) && $data[$f] !== $org->{$f})) {
            $data['status'] = 'pending';
            $data['verified_at'] = null;
        }

        $org->fill($data)->save();

        return new OrganizationResource($org->refresh());
    }
}
