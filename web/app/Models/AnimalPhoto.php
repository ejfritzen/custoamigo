<?php

namespace App\Models;

use Encore\Admin\Traits\DefaultDatetimeFormat;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;
use App\Support\ImageStorage;
use Illuminate\Support\Facades\Storage;

class AnimalPhoto extends Model
{
    use DefaultDatetimeFormat;
    protected $fillable = ['animal_id', 'path', 'thumb_path', 'position'];

    protected static function booted(): void
    {
        // Photos added from the admin panel arrive as plain files: shrink them and add a thumbnail.
        static::saving(function (AnimalPhoto $photo) {
            if ($photo->path && !$photo->thumb_path) {
                $photo->thumb_path = ImageStorage::optimizeExisting($photo->path);
            }
        });

        static::deleted(fn (AnimalPhoto $photo) => ImageStorage::delete($photo->path, $photo->thumb_path));
    }

    public function animal(): BelongsTo
    {
        return $this->belongsTo(Animal::class);
    }

    public function url(): string
    {
        return url('/storage/'.$this->path);
    }

    public function thumbUrl(): string
    {
        return url('/storage/'.($this->thumb_path ?: $this->path));
    }
}
