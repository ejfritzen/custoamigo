<?php

namespace App\Admin\Actions\Passport;

use Encore\Admin\Actions\RowAction;
use Illuminate\Database\Eloquent\Model;
use Laravel\Passport\ClientRepository;

class RegenerateClientSecret extends RowAction
{
    /**
     * Os botoes de acao nao passam pelas permissoes de rota: a verificacao e feita aqui.
     */
    public function authorize($user, $model)
    {
        return $user->isAdministrator();
    }

    public function handle(Model $model)
    {
        app(ClientRepository::class)->regenerateSecret($model);

        // The new secret is only available now; show it once.
        return $this->response()
            ->swal()
            ->html(sprintf(
                '<p>%s</p><pre style="user-select:all">%s</pre>',
                e(trans('passport.messages.copy_now')),
                e($model->plainSecret)
            ))
            ->success(trans('passport.messages.secret_regenerated'));
    }

    public function dialog()
    {
        $this->name = trans('passport.actions.regenerate_secret');
        $this->confirm(trans('passport.confirm.regenerate_secret'));
    }
}
