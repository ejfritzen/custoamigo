<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Http\Controllers\Controller;
use App\Http\Resources\ClinicResource;
use App\Models\Clinic;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;
use OpenApi\Annotations as OA;

class ClinicController extends Controller
{
    /**
     * @OA\Get(
     *   path="/v1/clinics",
     *   tags={"Clinics"},
     *   summary="Approved veterinary clinics; pass lat and lng to sort by distance",
     *   @OA\Parameter(name="q", in="query", @OA\Schema(type="string")),
     *   @OA\Parameter(name="state", in="query", @OA\Schema(type="string")),
     *   @OA\Parameter(name="city", in="query", @OA\Schema(type="string")),
     *   @OA\Parameter(name="emergency_24h", in="query", @OA\Schema(type="boolean")),
     *   @OA\Parameter(name="social_price", in="query", @OA\Schema(type="boolean")),
     *   @OA\Parameter(name="lat", in="query", @OA\Schema(type="number", format="float")),
     *   @OA\Parameter(name="lng", in="query", @OA\Schema(type="number", format="float")),
     *   @OA\Parameter(name="radius_km", in="query", description="Only with lat/lng", @OA\Schema(type="number")),
     *   @OA\Parameter(name="per_page", in="query", @OA\Schema(type="integer", default=15, maximum=50)),
     *   @OA\Response(response=200, description="Paginated list, with distance_km when lat/lng are given")
     * )
     */
    public function index(Request $request): AnonymousResourceCollection
    {
        $request->validate([
            'lat' => 'nullable|numeric|between:-90,90|required_with:lng',
            'lng' => 'nullable|numeric|between:-180,180|required_with:lat',
            'radius_km' => 'nullable|numeric|min:1|max:500',
        ]);

        $query = Clinic::query()->approved();

        if ($term = $request->query('q')) {
            $query->where(function ($q) use ($term) {
                $q->where('name', 'ilike', "%{$term}%")->orWhere('services', 'ilike', "%{$term}%");
            });
        }
        if ($request->filled('state')) {
            $query->where('state', strtoupper($request->query('state')));
        }
        if ($request->filled('city')) {
            $query->where('city', 'ilike', '%'.$request->query('city').'%');
        }
        foreach (['emergency_24h', 'social_price'] as $flag) {
            if ($request->has($flag)) {
                $query->where($flag, $request->boolean($flag));
            }
        }

        if ($request->filled('lat')) {
            $query->near(
                (float) $request->query('lat'),
                (float) $request->query('lng'),
                $request->filled('radius_km') ? (float) $request->query('radius_km') : null
            );
        } else {
            $query->orderBy('name');
        }

        return ClinicResource::collection(
            $query->paginate(min(max((int) $request->query('per_page', 15), 1), 50))->withQueryString()
        );
    }

    /**
     * @OA\Get(
     *   path="/v1/clinics/{id}",
     *   tags={"Clinics"},
     *   summary="Clinic details",
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Response(response=200, description="Clinic"),
     *   @OA\Response(response=404, description="Not found")
     * )
     */
    public function show(int $id): ClinicResource
    {
        return new ClinicResource(Clinic::query()->approved()->findOrFail($id));
    }
}
