<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Enums\AnimalStatus;
use App\Http\Controllers\Controller;
use App\Http\Requests\Api\AnimalRequest;
use App\Http\Resources\AnimalResource;
use App\Models\Animal;
use App\Models\AnimalPhoto;
use App\Support\ImageStorage;
use Illuminate\Http\JsonResponse;
use Illuminate\Http\Request;
use Illuminate\Http\Resources\Json\AnonymousResourceCollection;
use OpenApi\Annotations as OA;

/**
 * Animals of the signed-in ONG. New listings start as "pending" and only become public
 * after an admin approves them; "adopted" can only come from the adoption flow.
 */
class MyAnimalController extends Controller
{
    /**
     * @OA\Get(
     *   path="/v1/my/animals",
     *   tags={"My ONG"},
     *   summary="Animals of the own ONG, any status (user type: organization)",
     *   security={{"bearerAuth":{}}},
     *   @OA\Parameter(name="status", in="query", @OA\Schema(type="string", enum={"pending","available","in_process","adopted","archived"})),
     *   @OA\Response(response=200, description="Paginated list")
     * )
     */
    public function index(Request $request): AnonymousResourceCollection
    {
        $org = $this->organization($request);
        $query = $org->animals()->with(['photos', 'organization'])->orderByDesc('id');

        if ($request->filled('status')) {
            $query->where('status', $request->query('status'));
        }

        return AnimalResource::collection($query->paginate(20)->withQueryString());
    }

    /**
     * @OA\Get(
     *   path="/v1/my/animals/{id}",
     *   tags={"My ONG"},
     *   summary="One animal of the own ONG",
     *   security={{"bearerAuth":{}}},
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Response(response=200, description="Animal"),
     *   @OA\Response(response=404, description="Not found")
     * )
     */
    public function show(Request $request, int $id): AnimalResource
    {
        return new AnimalResource($this->own($request, $id));
    }

    /**
     * @OA\Post(
     *   path="/v1/my/animals",
     *   tags={"My ONG"},
     *   summary="Register an animal for adoption, with up to 8 photos (multipart); waits for admin approval",
     *   security={{"bearerAuth":{}}},
     *   @OA\RequestBody(@OA\MediaType(mediaType="multipart/form-data", @OA\Schema(
     *     required={"name","species"},
     *     @OA\Property(property="name", type="string"),
     *     @OA\Property(property="species", type="string", enum={"dog","cat","other"}),
     *     @OA\Property(property="sex", type="string", enum={"female","male","unknown"}),
     *     @OA\Property(property="size", type="string", enum={"small","medium","large"}),
     *     @OA\Property(property="age_months", type="integer"),
     *     @OA\Property(property="breed", type="string"),
     *     @OA\Property(property="color", type="string"),
     *     @OA\Property(property="description", type="string"),
     *     @OA\Property(property="temperament", type="string"),
     *     @OA\Property(property="vaccinated", type="boolean"),
     *     @OA\Property(property="neutered", type="boolean"),
     *     @OA\Property(property="dewormed", type="boolean"),
     *     @OA\Property(property="good_with_kids", type="boolean"),
     *     @OA\Property(property="good_with_dogs", type="boolean"),
     *     @OA\Property(property="good_with_cats", type="boolean"),
     *     @OA\Property(property="special_needs", type="string"),
     *     @OA\Property(property="photos[]", type="array", @OA\Items(type="string", format="binary"))
     *   ))),
     *   @OA\Response(response=201, description="Created"),
     *   @OA\Response(response=422, description="Validation error or ONG profile missing")
     * )
     */
    public function store(AnimalRequest $request): JsonResponse
    {
        $org = $this->organization($request);
        $animal = $org->animals()->create($request->safe()->except('photos') + ['status' => AnimalStatus::Pending->value]);
        $this->addPhotos($animal, $request->file('photos', []));

        return (new AnimalResource($animal->load(['photos', 'organization'])))->response()->setStatusCode(201);
    }

    /**
     * @OA\Post(
     *   path="/v1/my/animals/{id}",
     *   tags={"My ONG"},
     *   summary="Update an animal (partial; multipart so new photos can be added). PATCH also works without files.",
     *   security={{"bearerAuth":{}}},
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\RequestBody(@OA\MediaType(mediaType="multipart/form-data", @OA\Schema(
     *     @OA\Property(property="name", type="string"),
     *     @OA\Property(property="description", type="string"),
     *     @OA\Property(property="photos[]", type="array", @OA\Items(type="string", format="binary"))
     *   ))),
     *   @OA\Response(response=200, description="Updated"),
     *   @OA\Response(response=404, description="Not found")
     * )
     */
    public function update(AnimalRequest $request, int $id): AnimalResource
    {
        $animal = $this->own($request, $id);
        $animal->update($request->safe()->except('photos'));
        $this->addPhotos($animal, $request->file('photos', []));

        return new AnimalResource($animal->refresh()->load(['photos', 'organization']));
    }

    /**
     * @OA\Delete(
     *   path="/v1/my/animals/{id}",
     *   tags={"My ONG"},
     *   summary="Archive an animal (removes it from the public list; adopted animals cannot be archived)",
     *   security={{"bearerAuth":{}}},
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Response(response=200, description="Archived"),
     *   @OA\Response(response=422, description="Already adopted")
     * )
     */
    public function destroy(Request $request, int $id): JsonResponse
    {
        $animal = $this->own($request, $id);

        if ($animal->status === AnimalStatus::Adopted) {
            return response()->json(['message' => 'Adopted animals cannot be archived'], 422);
        }

        $animal->update(['status' => AnimalStatus::Archived->value]);

        return response()->json(['message' => 'Archived']);
    }

    /**
     * @OA\Delete(
     *   path="/v1/my/animals/{id}/photos/{photo}",
     *   tags={"My ONG"},
     *   summary="Remove one photo",
     *   security={{"bearerAuth":{}}},
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Parameter(name="photo", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Response(response=200, description="Removed")
     * )
     */
    public function destroyPhoto(Request $request, int $id, int $photo): JsonResponse
    {
        $animal = $this->own($request, $id);
        $record = $animal->photos()->findOrFail($photo);
        ImageStorage::delete($record->path, $record->thumb_path);
        $record->delete();

        return response()->json(['message' => 'Removed']);
    }

    /**
     * @OA\Post(
     *   path="/v1/my/animals/{id}/photos/{photo}/cover",
     *   tags={"My ONG"},
     *   summary="Make a photo the cover (first one)",
     *   security={{"bearerAuth":{}}},
     *   @OA\Parameter(name="id", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Parameter(name="photo", in="path", required=true, @OA\Schema(type="integer")),
     *   @OA\Response(response=200, description="Updated animal")
     * )
     */
    public function cover(Request $request, int $id, int $photo): AnimalResource
    {
        $animal = $this->own($request, $id);
        $animal->photos()->findOrFail($photo);

        $order = $animal->photos->pluck('id')->reject(fn ($pid) => $pid === $photo)->values();
        $order->prepend($photo)->each(fn ($pid, $pos) => AnimalPhoto::whereKey($pid)->update(['position' => $pos]));

        return new AnimalResource($animal->refresh()->load(['photos', 'organization']));
    }

    private function organization(Request $request)
    {
        $org = $request->user('app')->organization;
        abort_unless($org, 422, 'Create your ONG profile first');

        return $org;
    }

    private function own(Request $request, int $id): Animal
    {
        return $this->organization($request)->animals()->with(['photos', 'organization'])->findOrFail($id);
    }

    /**
     * @param  array<int, \Illuminate\Http\UploadedFile>  $files
     */
    private function addPhotos(Animal $animal, array $files): void
    {
        $room = AnimalRequest::MAX_PHOTOS - $animal->photos()->count();
        $position = (int) $animal->photos()->max('position') + 1;

        foreach (array_slice($files, 0, max($room, 0)) as $file) {
            $animal->photos()->create(ImageStorage::store($file, "animals/{$animal->id}") + ['position' => $position++]);
        }
    }
}
