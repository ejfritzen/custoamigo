<?php

use App\Http\Controllers\Api\v1\AuthController;
use App\Http\Controllers\Api\v1\CustomerController;
use App\Http\Controllers\Api\v1\Mobile\AnimalController as AppAnimalController;
use App\Http\Controllers\Api\v1\Mobile\AuthController as AppAuthController;
use App\Http\Controllers\Api\v1\Mobile\ClinicController as AppClinicController;
use App\Http\Controllers\Api\v1\Mobile\MyAnimalController as AppMyAnimalController;
use App\Http\Controllers\Api\v1\Mobile\MyClinicController as AppMyClinicController;
use App\Http\Controllers\Api\v1\Mobile\MyOrganizationController as AppMyOrganizationController;
use App\Http\Controllers\Api\v1\Mobile\OrganizationController as AppOrganizationController;
use App\Http\Controllers\Api\v1\Mobile\SupportController as AppSupportController;
use Illuminate\Support\Facades\Route;

Route::prefix('v1')->name('api.')->group(function () {
    Route::post('user-login', [AuthController::class, 'login'])->middleware('throttle:10,1')->name('login');

    Route::middleware(['auth:api', 'api.permission:customers'])->group(function () {
        Route::apiResource('customers', CustomerController::class);
    });

    // ---- app mobile Custo Amigo ----
    // Auth
    Route::post('auth/register', [AppAuthController::class, 'register'])
        ->middleware('throttle:5,1,register')->name('auth.register');
    Route::post('auth/login', [AppAuthController::class, 'login'])
        ->middleware('throttle:10,1,login')->name('auth.login');
    Route::post('auth/forgot-password', [AppAuthController::class, 'forgotPassword'])
        ->middleware('throttle:5,1,forgot')->name('auth.forgot');
    Route::post('auth/reset-password', [AppAuthController::class, 'resetPassword'])
        ->middleware('throttle:5,1,reset')->name('auth.reset');

    // Public catalogue: only approved ONGs/clinics and publicly visible animals.
    Route::get('animals', [AppAnimalController::class, 'index'])->name('animals.index');
    Route::get('animals/{id}', [AppAnimalController::class, 'show'])->whereNumber('id')->name('animals.show');
    Route::get('organizations', [AppOrganizationController::class, 'index'])->name('organizations.index');
    Route::get('organizations/{id}', [AppOrganizationController::class, 'show'])->whereNumber('id')->name('organizations.show');
    Route::get('clinics', [AppClinicController::class, 'index'])->name('clinics.index');
    Route::get('clinics/{id}', [AppClinicController::class, 'show'])->whereNumber('id')->name('clinics.show');

    Route::get('support', [AppSupportController::class, 'show'])->name('support.show');

    Route::middleware('auth:app')->group(function () {
        Route::post('auth/logout', [AppAuthController::class, 'logout'])->name('auth.logout');
        Route::get('auth/me', [AppAuthController::class, 'me'])->name('auth.me');
        Route::patch('auth/me', [AppAuthController::class, 'updateMe'])->name('auth.me.update');

        // ONG area
        Route::middleware('api.type:organization')->prefix('my')->name('my.')->group(function () {
            Route::get('organization', [AppMyOrganizationController::class, 'show'])->name('organization.show');
            Route::post('organization', [AppMyOrganizationController::class, 'save'])->name('organization.save');

            Route::get('animals', [AppMyAnimalController::class, 'index'])->name('animals.index');
            Route::post('animals', [AppMyAnimalController::class, 'store'])->name('animals.store');
            Route::get('animals/{id}', [AppMyAnimalController::class, 'show'])->whereNumber('id')->name('animals.show');
            Route::match(['post', 'patch', 'put'], 'animals/{id}', [AppMyAnimalController::class, 'update'])->whereNumber('id')->name('animals.update');
            Route::delete('animals/{id}', [AppMyAnimalController::class, 'destroy'])->whereNumber('id')->name('animals.destroy');
            Route::delete('animals/{id}/photos/{photo}', [AppMyAnimalController::class, 'destroyPhoto'])->name('animals.photos.destroy');
            Route::post('animals/{id}/photos/{photo}/cover', [AppMyAnimalController::class, 'cover'])->name('animals.photos.cover');
        });

        // Clinic area
        Route::middleware('api.type:clinic')->prefix('my')->name('my.')->group(function () {
            Route::get('clinic', [AppMyClinicController::class, 'show'])->name('clinic.show');
            Route::post('clinic', [AppMyClinicController::class, 'save'])->name('clinic.save');
        });
    });
});
