# Admin Base

## 1.0.0 - 2026-12-24

- Laravel 13, laravel-admin, Passport, PostgreSQL e Docker (PHP 8.3).
- Painel com papéis, permissões e menu em `config/acl.php`; exemplo de CRUD e API (Clientes).
- Tarefas agendadas geridas no painel; documentação das APIs em `/api-docs`.
- Nome do projeto, contentores e portas configuráveis pelo `.env`.
- Fotos JPEG e WebP no upload (GD).

Ao atualizar de uma cópia anterior: `docker compose build app && docker compose up -d`.
