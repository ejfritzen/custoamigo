<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('animals', function (Blueprint $table) {
            $table->id();
            $table->foreignId('organization_id')->constrained()->cascadeOnDelete();
            $table->string('name');
            $table->string('species', 20)->default('dog')->index();
            $table->string('sex', 20)->default('unknown');
            $table->string('size', 20)->nullable()->index();
            $table->unsignedSmallInteger('age_months')->nullable();
            $table->string('breed')->nullable();
            $table->string('color')->nullable();
            $table->text('description')->nullable();
            $table->text('temperament')->nullable();
            $table->boolean('vaccinated')->default(false);
            $table->boolean('neutered')->default(false);
            $table->boolean('dewormed')->default(false);
            $table->boolean('good_with_kids')->nullable();
            $table->boolean('good_with_dogs')->nullable();
            $table->boolean('good_with_cats')->nullable();
            $table->text('special_needs')->nullable();
            $table->string('status', 20)->default('pending')->index();
            $table->text('rejection_reason')->nullable();
            $table->timestamp('published_at')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });

        Schema::create('animal_photos', function (Blueprint $table) {
            $table->id();
            $table->foreignId('animal_id')->constrained()->cascadeOnDelete();
            $table->string('path');
            $table->string('thumb_path')->nullable();
            $table->unsignedSmallInteger('position')->default(0);
            $table->timestamps();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('animal_photos');
        Schema::dropIfExists('animals');
    }
};
