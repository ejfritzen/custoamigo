<?php

namespace App\Support;

use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use Illuminate\Support\Str;
use Intervention\Image\Facades\Image;

/**
 * Stores user uploads on the public disk: the photo is re-encoded as JPEG (this also strips
 * EXIF/GPS data and fixes the phone orientation) and a smaller thumbnail is kept next to it.
 */
class ImageStorage
{
    /** Keep proportions and never enlarge (Intervention 2 constraints are not chainable). */
    private static function fit(): \Closure
    {
        return function ($constraint) {
            $constraint->aspectRatio();
            $constraint->upsize();
        };
    }

    /**
     * @return array{path: string, thumb_path: string}
     */
    public static function store(UploadedFile $file, string $directory): array
    {
        $name = Str::uuid()->toString();
        $disk = Storage::disk('public');

        $full = Image::make($file->getRealPath())->orientate()
            ->resize(1600, 1600, self::fit())
            ->encode('jpg', 82);
        $thumb = Image::make($file->getRealPath())->orientate()
            ->fit(480, 480)
            ->encode('jpg', 78);

        $path = "{$directory}/{$name}.jpg";
        $thumbPath = "{$directory}/{$name}_thumb.jpg";
        $disk->put($path, (string) $full);
        $disk->put($thumbPath, (string) $thumb);

        return ['path' => $path, 'thumb_path' => $thumbPath];
    }

    /**
     * Re-encodes a file already on the public disk (uploaded via the admin panel) and returns
     * the path of its new thumbnail.
     */
    public static function optimizeExisting(string $path): ?string
    {
        $disk = Storage::disk('public');
        if (!$disk->exists($path)) {
            return null;
        }

        $absolute = $disk->path($path);
        $full = Image::make($absolute)->orientate()
            ->resize(1600, 1600, self::fit())
            ->encode('jpg', 82);
        $disk->put($path, (string) $full);

        $thumbPath = preg_replace('/(\.[a-z0-9]+)?$/i', '_thumb.jpg', $path, 1);
        $disk->put($thumbPath, (string) Image::make($absolute)->fit(480, 480)->encode('jpg', 78));

        return $thumbPath;
    }

    public static function delete(?string ...$paths): void
    {
        Storage::disk('public')->delete(array_filter($paths));
    }
}
