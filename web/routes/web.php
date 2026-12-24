<?php

use App\Http\Controllers\ApiDocsController;
use App\Http\Controllers\Auth\ForgotPasswordController;
use App\Http\Controllers\Auth\ResetPasswordController;
use Illuminate\Support\Facades\Route;

// pagina publica: o app web publicado por app/publish-web.sh; sem ele, vai para o painel
Route::get('/', fn () => is_file($page = public_path('app/index.html'))
    ? response()->file($page)
    : redirect('/' . config('admin.route.prefix')));
Route::redirect('/login', '/' . config('admin.route.prefix') . '/auth/login')->name('login');

Route::get('/forgot-password', [ForgotPasswordController::class, 'showLinkRequestForm'])->name('forgot-password');
Route::post('/forgot-password', [ForgotPasswordController::class, 'sendResetLinkEmail'])->name('password.email');
Route::get('password/reset/{token}', [ResetPasswordController::class, 'showResetForm'])->name('password.reset');
Route::post('/password/update', [ResetPasswordController::class, 'reset'])->name('password.update');

Route::get('/api-docs', [ApiDocsController::class, 'index'])->name('api_docs.index');
Route::get('/api-docs/{group}', [ApiDocsController::class, 'show'])->name('api_docs.view');
Route::get('/api-docs/{group}/json', [ApiDocsController::class, 'json'])->name('api_docs.json');
Route::get('/api-docs/{group}/yaml', [ApiDocsController::class, 'yaml'])->name('api_docs.yaml');
