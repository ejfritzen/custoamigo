# CLAUDE.md

Custo Amigo (projeto derivado do Admin Base, remoto `base`): painel e API em `web/`, app Flutter em `app/`.
O que servir a qualquer projeto faz-se no Admin Base; aqui fica só o que é do Custo Amigo.

Base de administração: PHP 8.3, Laravel 13, laravel-admin 1.8, Passport 13, PostgreSQL 13. Aplicação em `web/`.

- Ambiente: `cd web && docker compose up -d` (painel em http://127.0.0.1:8180/admin).
- `artisan` e `composer` correm dentro do container: `docker compose exec app ...`.
- Indentação de 4 espaços, classes PascalCase, métodos camelCase, nomes em inglês.
- Preferir o que o Laravel e o laravel-admin já oferecem.
- ACL e menu só em `web/config/acl.php`; CSS próprio em `web/public/css/brand.css`.
- Novo controlo: seguir `docs/NOVO-CONTROLO.md`.
- Sem testes automatizados.
