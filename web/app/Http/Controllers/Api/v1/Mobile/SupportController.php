<?php

namespace App\Http\Controllers\Api\v1\Mobile;

use App\Http\Controllers\Controller;
use App\Support\PixPayload;
use Illuminate\Http\JsonResponse;
use OpenApi\Annotations as OA;

/**
 * Dados para apoiar o desenvolvimento do app. Configurados no painel (Tools > Config),
 * nunca no codigo: support.pix_key, support.pix_name e support.pix_city.
 */
class SupportController extends Controller
{
    /**
     * @OA\Get(path="/v1/support", tags={"Support"}, summary="PIX to support the app development",
     *   @OA\Response(response=200, description="data is null when not configured"))
     */
    public function show(): JsonResponse
    {
        $key = (string) config('support.pix_key');
        $name = (string) config('support.pix_name');

        if ($key === '' || $name === '') {
            return response()->json(['data' => null]);
        }

        return response()->json(['data' => [
            'pix_key' => $key,
            'name' => $name,
            'payload' => PixPayload::make($key, $name, (string) config('support.pix_city', 'BRASIL')),
        ]]);
    }
}
