<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Http\Controllers\Controller;
use App\Http\Resources\AnimalResource;
use App\Models\Animal;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;
use OpenApi\Annotations as OA;

class AnimalController extends Controller
{
    /**
     * @OA\Get(
     *   path="/v1/animals",
     *   tags={"Animals"},
     *   summary="Animals available for adoption (approved ONGs only)",
     *   @OA\Parameter(name="species", in="query", @OA\Schema(type="string", enum={"dog","cat","other"})),
     *   @OA\Parameter(name="sex", in="query", @OA\Schema(type="string", enum={"female","male","unknown"})),
     *   @OA\Parameter(name="size", in="query", @OA\Schema(type="string", enum={"small","medium","large"})),
     *   @OA\Parameter(name="state", in="query", @OA\Schema(type="string", example="RS")),
     *   @OA\Parameter(name="city", in="query", @OA\Schema(type="string")),
     *   @OA\Parameter(name="organization_id", in="query", @OA\Schema(type="integer")),
     *   @OA\Parameter(name="q", in="query", description="Name, breed or color", @OA\Schema(type="string")),
     *   @OA\Parameter(name="per_page", in="query", @OA\Schema(type="integer", default=12, maximum=50)),
     *   @OA\Response(response=200, description="Paginated list")
     * )
     */
    public function index(Request $request): AnonymousResourceCollection
    {
        $query = Animal::query()->public()->with(['photos', 'organization']);

        foreach (['species', 'sex', 'size', 'organization_id'] as $field) {
            if ($request->filled($field)) {
                $query->where($field, $request->query($field));
            }
        }

        $query->whereHas('organization', function ($q) use ($request) {
            if ($request->filled('state')) {
                $q->where('state', strtoupper($request->query('state')));
            }
            if ($request->filled('city')) {
                $q->where('city', 'ilike', '%'.$request->query('city').'%');
            }
        });

        if ($term = $request->query('q')) {
            $query->where(function ($q) use ($term) {
                $q->where('name', 'ilike', "%{$term}%")
                    ->orWhere('breed', 'ilike', "%{$term}%")
                    ->orWhere('color', 'ilike', "%{$term}%");
            });
        }

        $perPage = min(max((int) $request->query('per_page', 12), 1), 50);

        return AnimalResource::collection(
            $query->orderByDesc('published_at')->orderByDesc('id')->paginate($perPage)->withQueryString()
        );
    }

    /**
     * @OA\Get(
     *   path="/v1/animals/{id}",
     *   tags={"Animals"},
     *   summary="Animal details with all photos",
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Response(response=200, description="Animal"),
     *   @OA\Response(response=404, description="Not found or not public")
     * )
     */
    public function show(int $id): AnimalResource
    {
        $animal = Animal::query()->public()->with(['photos', 'organization'])->findOrFail($id);

        return new AnimalResource($animal);
    }
}
