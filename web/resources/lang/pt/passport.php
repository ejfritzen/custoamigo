<?php

return [
    'clients' => [
        'title' => 'Clientes OAuth',
    ],
    'tokens' => [
        'title' => 'Tokens de API',
        'new_personal' => 'Novo token de acesso pessoal',
    ],
    'columns' => [
        'client_id' => 'ID do cliente',
        'secret' => 'Secret',
        'name' => 'Nome',
        'type' => 'Tipo',
        'provider' => 'Provider de usuários',
        'redirect' => 'URL de redirecionamento',
        'confidential' => 'Cliente confidencial',
        'revoked' => 'Revogado',
        'user' => 'Usuário',
        'client' => 'Cliente',
        'scopes' => 'Escopos',
        'expires_at' => 'Expira em',
        'token_id' => 'ID do token',
    ],
    'types' => [
        'password' => 'Password grant',
        'client_credentials' => 'Client credentials',
        'personal_access' => 'Acesso pessoal',
        'authorization_code' => 'Authorization code',
    ],
    'actions' => [
        'revoke' => 'Revogar',
        'regenerate_secret' => 'Gerar novo secret',
    ],
    'confirm' => [
        'revoke_client' => 'Revogar este cliente? Os tokens dele deixam de funcionar.',
        'regenerate_secret' => 'Gerar um novo secret? As aplicações que usam o atual deixam de funcionar.',
        'revoke_token' => 'Revogar este token?',
    ],
    'messages' => [
        'copy_now' => 'Copie este valor agora. Ele não será exibido novamente.',
        'client_created' => 'Cliente criado',
        'client_revoked' => 'Cliente revogado',
        'secret_regenerated' => 'Novo secret gerado',
        'token_created' => 'Token criado',
        'token_revoked' => 'Token revogado',
        'public_client' => '(cliente público - sem secret)',
        'no_personal_client' => 'Não existe cliente de acesso pessoal para este provider. Crie um antes em Clientes OAuth (tipo: Acesso pessoal).',
    ],
    'help' => [
        'provider' => 'Provider de autenticação usado pelos usuários deste cliente.',
        'redirect' => 'Obrigatório para clientes Authorization code.',
        'confidential' => 'Somente password grant: gera um secret para este cliente.',
        'token_name' => 'Um nome para identificar onde este token é usado.',
    ],
];
