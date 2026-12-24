<?php

return [
    'clients' => [
        'title' => 'OAuth Clients',
    ],
    'tokens' => [
        'title' => 'API Tokens',
        'new_personal' => 'New personal access token',
    ],
    'columns' => [
        'client_id' => 'Client ID',
        'secret' => 'Secret',
        'name' => 'Name',
        'type' => 'Type',
        'provider' => 'User provider',
        'redirect' => 'Redirect URL',
        'confidential' => 'Confidential client',
        'revoked' => 'Revoked',
        'user' => 'User',
        'client' => 'Client',
        'scopes' => 'Scopes',
        'expires_at' => 'Expires at',
        'token_id' => 'Token ID',
    ],
    'types' => [
        'password' => 'Password grant',
        'client_credentials' => 'Client credentials',
        'personal_access' => 'Personal access',
        'authorization_code' => 'Authorization code',
    ],
    'actions' => [
        'revoke' => 'Revoke',
        'regenerate_secret' => 'Regenerate secret',
    ],
    'confirm' => [
        'revoke_client' => 'Revoke this client? Its tokens will stop working.',
        'regenerate_secret' => 'Generate a new secret? Applications using the current one will stop working.',
        'revoke_token' => 'Revoke this token?',
    ],
    'messages' => [
        'copy_now' => 'Copy this value now. It will not be shown again.',
        'client_created' => 'Client created',
        'client_revoked' => 'Client revoked',
        'secret_regenerated' => 'New secret generated',
        'token_created' => 'Token created',
        'token_revoked' => 'Token revoked',
        'public_client' => '(public client - no secret)',
        'no_personal_client' => 'There is no personal access client for this user provider. Create one first in OAuth Clients (type: Personal access).',
    ],
    'help' => [
        'provider' => 'Auth provider used to authenticate the users of this client.',
        'redirect' => 'Required for Authorization code clients.',
        'confidential' => 'Password grant only: generate a secret for this client.',
        'token_name' => 'A label to identify what this token is used for.',
    ],
];
