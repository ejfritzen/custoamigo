<?php

/*
 * Comandos que podem ser agendados pelo painel (Tools > Scheduled Tasks).
 * So entra o que estiver aqui: um campo livre permitiria correr, por exemplo, migrate:fresh.
 */
return [
    'commands' => [
        'passport:purge' => 'Limpar tokens expirados ou revogados',
        'queue:prune-failed' => 'Limpar jobs falhados antigos (ex.: --hours=168)',
        'cache:clear' => 'Limpar a cache',
        'view:clear' => 'Limpar as views compiladas',
        'l5-swagger:generate' => 'Gerar a documentacao das APIs (ex.: --all)',
    ],

    // execucoes guardadas por tarefa
    'keep_runs' => 100,
];
