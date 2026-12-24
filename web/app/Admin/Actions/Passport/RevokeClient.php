<?php

namespace App\Admin\Actions\Passport;

use Encore\Admin\Actions\RowAction;
use Illuminate\Database\Eloquent\Model;
use Laravel\Passport\ClientRepository;

class RevokeClient extends RowAction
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
        app(ClientRepository::class)->delete($model);

        return $this->response()->success(trans('passport.messages.client_revoked'))->refresh();
    }

    public function dialog()
    {
        $this->name = trans('passport.actions.revoke');
        $this->confirm(trans('passport.confirm.revoke_client'));
    }
}
