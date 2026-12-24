<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    public function up(): void
    {
        Schema::create('clinics', function (Blueprint $table) {
            $table->id();
            $table->foreignId('user_id')->nullable()->unique()->constrained('app_users')->nullOnDelete();
            $table->string('name');
            $table->text('description')->nullable();
            $table->string('document', 20)->nullable()->comment('CNPJ');
            $table->string('crmv', 30)->nullable();
            $table->string('email')->nullable();
            $table->string('phone', 30)->nullable();
            $table->string('whatsapp', 30)->nullable();
            $table->string('website')->nullable();
            $table->string('instagram')->nullable();
            $table->string('address')->nullable();
            $table->string('city')->nullable()->index();
            $table->string('state', 2)->nullable()->index();
            $table->decimal('lat', 10, 7)->nullable();
            $table->decimal('lng', 10, 7)->nullable();
            $table->text('opening_hours')->nullable();
            $table->text('services')->nullable();
            $table->boolean('emergency_24h')->default(false)->index();
            $table->boolean('social_price')->default(false)->index();
            $table->string('logo_path')->nullable();
            $table->string('status', 20)->default('pending')->index();
            $table->text('rejection_reason')->nullable();
            $table->timestamps();
            $table->softDeletes();
        });
    }

    public function down(): void
    {
        Schema::dropIfExists('clinics');
    }
};
