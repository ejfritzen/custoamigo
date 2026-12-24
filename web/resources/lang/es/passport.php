<?php

return [
    'clients' => [
        'title' => 'Clientes OAuth',
    ],
    'tokens' => [
        'title' => 'Tokens de API',
        'new_personal' => 'Nuevo token de acceso personal',
    ],
    'columns' => [
        'client_id' => 'ID del cliente',
        'secret' => 'Secret',
        'name' => 'Nombre',
        'type' => 'Tipo',
        'provider' => 'Provider de usuarios',
        'redirect' => 'URL de redirección',
        'confidential' => 'Cliente confidencial',
        'revoked' => 'Revocado',
        'user' => 'Usuario',
        'client' => 'Cliente',
        'scopes' => 'Alcances',
        'expires_at' => 'Caduca el',
        'token_id' => 'ID del token',
    ],
    'types' => [
        'password' => 'Password grant',
        'client_credentials' => 'Client credentials',
        'personal_access' => 'Acceso personal',
        'authorization_code' => 'Authorization code',
    ],
    'actions' => [
        'revoke' => 'Revocar',
        'regenerate_secret' => 'Regenerar secret',
    ],
    'confirm' => [
        'revoke_client' => '¿Revocar este cliente? Sus tokens dejarán de funcionar.',
        'regenerate_secret' => '¿Generar un nuevo secret? Las aplicaciones que usan el actual dejarán de funcionar.',
        'revoke_token' => '¿Revocar este token?',
    ],
    'messages' => [
        'copy_now' => 'Copie este valor ahora. No se mostrará de nuevo.',
        'client_created' => 'Cliente creado',
        'client_revoked' => 'Cliente revocado',
        'secret_regenerated' => 'Nuevo secret generado',
        'token_created' => 'Token creado',
        'token_revoked' => 'Token revocado',
        'public_client' => '(cliente público - sin secret)',
        'no_personal_client' => 'No existe un cliente de acceso personal para este provider. Cree uno antes en Clientes OAuth (tipo: Acceso personal).',
    ],
    'help' => [
        'provider' => 'Provider de autenticación usado por los usuarios de este cliente.',
        'redirect' => 'Obligatorio para clientes Authorization code.',
        'confidential' => 'Solo password grant: genera un secret para este cliente.',
        'token_name' => 'Un nombre para identificar dónde se usa este token.',
    ],
];
