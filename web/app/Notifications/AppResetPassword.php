<?php

namespace App\Notifications;

use Illuminate\Auth\Notifications\ResetPassword;

/**
 * Link de recuperacao dos utilizadores do app (o dos administradores continua o do painel).
 */
class AppResetPassword extends ResetPassword
{
    protected function resetUrl($notifiable)
    {
        return config('app.url') . '/reset-password?token=' . $this->token . '&email=' . urlencode($notifiable->email);
    }
}
