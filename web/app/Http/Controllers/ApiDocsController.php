<?php

namespace App\Http\Controllers;

use Symfony\Component\Yaml\Yaml;

/**
 * Indice da documentacao das APIs (/api-docs), com um grupo por entrada de config/l5-swagger.php.
 */
class ApiDocsController extends Controller
{
    public function index()
    {
        $groups = collect(config('l5-swagger.documentations'))
            ->map(fn ($config, $key) => [
                'key' => $key,
                'title' => $config['api']['title'],
                'description' => $config['api']['description'] ?? null,
            ])
            ->values();

        return view('api-docs-index', ['groups' => $groups]);
    }

    public function show(string $group)
    {
        $config = $this->group($group);

        return view('api-docs-view', [
            'title' => $config['api']['title'],
            'url' => url($config['routes']['api']),
            'yamlUrl' => route('api_docs.yaml', $group),
            'group' => $group,
        ]);
    }

    public function json(string $group)
    {
        $file = $this->group($group)['paths']['docs_json'];

        return response()->download($this->path($file), $file, ['Content-Type' => 'application/json']);
    }

    public function yaml(string $group)
    {
        $paths = $this->group($group)['paths'];
        $spec = json_decode(file_get_contents($this->path($paths['docs_json'])), true);

        return response(Yaml::dump($spec, 10, 2), 200, [
            'Content-Type' => 'application/x-yaml',
            'Content-Disposition' => "inline; filename=\"{$paths['docs_yaml']}\"",
        ]);
    }

    private function group(string $group): array
    {
        $documentations = config('l5-swagger.documentations');

        abort_unless(array_key_exists($group, $documentations), 404);

        return $documentations[$group];
    }

    private function path(string $file): string
    {
        $path = storage_path("api-docs/{$file}");

        abort_unless(file_exists($path), 404, 'Spec not found: run php artisan l5-swagger:generate --all');

        return $path;
    }
}
