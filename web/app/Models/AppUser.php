<?php

namespace App\Models;

use Encore\Admin\Traits\DefaultDatetimeFormat;
use App\Enums\UserType;
use App\Notifications\AppResetPassword;
use Illuminate\Database\Eloquent\Relations\HasOne;
use Illuminate\Foundation\Auth\User as Authenticatable;
use Illuminate\Notifications\Notifiable;
use Laravel\Passport\Contracts\OAuthenticatable;
use Laravel\Passport\HasApiTokens;

/**
 * Utilizador do app: adotante, ONG/abrigo ou clinica veterinaria.
 * Os administradores do painel sao outro modelo (tabela admin_users).
 */
class AppUser extends Authenticatable implements OAuthenticatable
{
    use DefaultDatetimeFormat;
    use HasApiTokens, Notifiable;

    protected $fillable = [
        'name', 'email', 'password', 'type', 'phone', 'city', 'state',
        'accepted_terms_at', 'active',
    ];

    protected $hidden = ['password', 'remember_token'];

    protected $attributes = ['type' => 'adopter', 'active' => true];

    protected $casts = [
        'email_verified_at' => 'datetime',
        'accepted_terms_at' => 'datetime',
        'password' => 'hashed',
        'active' => 'boolean',
        'type' => UserType::class,
    ];

    public function organization(): HasOne
    {
        return $this->hasOne(Organization::class, 'user_id');
    }

    public function clinic(): HasOne
    {
        return $this->hasOne(Clinic::class, 'user_id');
    }

    public function isType(UserType ...$types): bool
    {
        return in_array($this->type, $types, true);
    }

    public function sendPasswordResetNotification($token): void
    {
        $this->notify(new AppResetPassword($token));
    }
}
