<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Http\Controllers\Controller;
use App\Http\Resources\OrganizationResource;
use App\Models\Organization;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;
use OpenApi\Annotations as OA;

class OrganizationController extends Controller
{
    /**
     * @OA\Get(
     *   path="/v1/organizations",
     *   tags={"Organizations"},
     *   summary="Approved ONGs and shelters",
     *   @OA\Parameter(name="q", in="query", @OA\Schema(type="string")),
     *   @OA\Parameter(name="state", in="query", @OA\Schema(type="string")),
     *   @OA\Parameter(name="city", in="query", @OA\Schema(type="string")),
     *   @OA\Parameter(name="per_page", in="query", @OA\Schema(type="integer", default=15, maximum=50)),
     *   @OA\Response(response=200, description="Paginated list")
     * )
     */
    public function index(Request $request): AnonymousResourceCollection
    {
        $query = Organization::query()->approved()->orderBy('name');

        if ($term = $request->query('q')) {
            $query->where('name', 'ilike', "%{$term}%");
        }
        if ($request->filled('state')) {
            $query->where('state', strtoupper($request->query('state')));
        }
        if ($request->filled('city')) {
            $query->where('city', 'ilike', '%'.$request->query('city').'%');
        }

        return OrganizationResource::collection(
            $query->paginate(min(max((int) $request->query('per_page', 15), 1), 50))->withQueryString()
        );
    }

    /**
     * @OA\Get(
     *   path="/v1/organizations/{id}",
     *   tags={"Organizations"},
     *   summary="ONG profile",
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Response(response=200, description="ONG"),
     *   @OA\Response(response=404, description="Not found")
     * )
     */
    public function show(int $id): OrganizationResource
    {
        return new OrganizationResource(Organization::query()->approved()->findOrFail($id));
    }
}
