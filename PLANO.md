# Plano: base limpa Laravel 13 + laravel-admin

Repositório novo e pessoal, separado do `fusion-manager.git`. Fontes em `/mnt/backup/Pessoal/web/new/personal-l13`.

## Stack

PHP 8.3, Laravel 13, Passport 13, laravel-admin 1.8.19, PostgreSQL, Docker.
Portas: 8090 (web) e 5440 (banco).

## Abordagem

"Falso fork" do Sales Manager: partir dos arquivos dele, **sem o histórico git**, e retirar o que é negócio.
Tudo o que ele faz como plataforma continua funcionando. Controllers, models, migrations e dados de negócio
saem. O visual (CSS) muda depois, concentrado em arquivos próprios para facilitar a troca.

A cópia é feita a partir da `release-1.60.9.1-1-qa` só depois que a atualização em curso nela terminar.
O histórico fica de fora porque carrega todo o código de negócio e arquivos sensíveis.

| Entra | Fica de fora |
|---|---|
| Painel laravel-admin (login, usuários, papéis, permissões, menu) | Regras de negócio do SM |
| Passport, com telas de clientes OAuth e tokens | SOAP e segundo banco fiscal |
| ACL por papel, definida em arquivo de config | Chaves, `.env` e certificados |
| Login, recuperação de senha e multi-idioma (en, pt, pt-BR, es) | App mobile e deploy em servidor (depois) |
| API versionada (`/api/v1`) com Swagger | Terminal web, editor de `.env` e `phpinfo` (expõem o servidor) |
| Fila com 3 prioridades, agendador, configurações no admin | |
| Docker (app, fila, PostgreSQL) | |

## Fases

0. **Inventário:** listar tudo o que o SM faz e marcar cada item como fica, sai ou vira exemplo, para você rever.
1. **Cópia limpa e Docker:** copiar os arquivos, retirar o negócio, `git init`, containers. A fila só sobe depois do migrate.
2. **Painel:** laravel-admin e extensões (config, log-viewer, scheduling, api-tester, multi-language),
   com o ajuste de compatibilidade necessário.
3. **Autenticação:** Passport, telas de administração, login da API, `client_credentials`, `password` e token pessoal.
4. **ACL e menu:** um arquivo de config define papéis e menus; seeders podem rodar várias vezes sem duplicar.
5. **Exemplo de Clientes:**
   - migration, model e enum de status;
   - `CustomerController` no admin (lista, filtros, formulário, detalhe, exportação);
   - API `GET/POST/PUT/DELETE /api/v1/customers` com token, validação e Swagger;
   - menu, permissões e traduções.
6. **Documentação:** `README`, `CLAUDE.md` e guia "como criar um novo controle".

## Validação

- Subir do zero com `docker compose up` em banco vazio.
- Entrar no `/admin`; criar, editar e apagar um cliente.
- Criar um cliente OAuth, obter token e chamar a API de clientes.
- Entrar com usuário sem permissão e confirmar o bloqueio.

## Risco

O laravel-admin 1.x quase não recebe manutenção. Funciona no Laravel 13, mas versões futuras do Laravel
podem exigir novos ajustes.
