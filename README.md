# Custo Amigo

Adoção responsável de animais: painel e API em `web/` (criados a partir do Admin Base), app Flutter em `app/`.

- ONGs, clínicas, animais e utilizadores do app: menu **Entities** do painel.
- App no navegador em http://127.0.0.1:8180/ (publicar com `app/publish-web.sh`); o painel fica em `/admin`.
- Os utilizadores do app (tabela `app_users`, guarda `auth:app`) são separados dos administradores do painel.
- API do app: `/api/v1/...`, documentada em `/api-docs` (grupo Custo Amigo API). App: ver [app/README.md](app/README.md).
- Melhorias da base: `git pull base master`.

## Arrancar

```sh
cd web
docker compose up -d --build
```

No primeiro arranque instala as dependências, cria o `.env`, o banco, o administrador e as chaves do Passport.

| O quê | Onde |
|---|---|
| Painel | http://127.0.0.1:8180/admin (`admin@example.com` / `admin`) |
| Documentação das APIs | http://127.0.0.1:8180/api-docs (índice por grupo, JSON e YAML; pública, sem login) |
| Swagger | http://127.0.0.1:8180/api/documentation |
| Banco | `127.0.0.1:5441`, `custoamigo`, `postgres` / `admin` |

**Dados de exemplo:** com `IMPORT_DEMO_DATA=true` no `.env`, `php artisan db:seed` cria `manager@example.com` e
`operator@example.com` (senha `secret123`) e 12 clientes fictícios.

**Antes de publicar:** troque as senhas (`ADMIN_PASSWORD`, `DB_PASSWORD`), ponha `APP_DEBUG=false` e
`L5_SWAGGER_GENERATE_ALWAYS=false`.

## API de Clientes (exemplo)

```sh
TOKEN=$(curl -s -X POST http://127.0.0.1:8180/api/v1/user-login -H 'Accept: application/json' \
  -d email=admin@example.com -d password=admin | python3 -c 'import sys,json;print(json.load(sys.stdin)["access_token"])')

curl -s http://127.0.0.1:8180/api/v1/customers -H 'Accept: application/json' -H "Authorization: Bearer $TOKEN"
```

No Swagger: chame `POST /v1/user-login`, copie o `access_token` e cole em **Authorize**.

A API respeita as permissões do painel: quem não tem a permissão `customers` recebe 403.

## Tarefas agendadas

Em **Tools > Scheduled Tasks** (só administrador): criar, desligar ou mudar o horário sem commit; vale em cerca de um
minuto. No horário marcado, o comando corre no próprio scheduler; o **Executar agora** passa pela fila `low`. Ambos
ficam no histórico. Um comando novo precisa de código e de entrar em
`web/config/scheduler.php`.

| Para | Como |
|---|---|
| Horário livre | Tipo **Expressão cron** |
| Vários horários por dia | Tipo **Horários do dia**: `08:00;12:00;18:00` |
| Só dentro de um período | **Só a partir de** e **Só até** (ex.: 12:10 e 23:49) |
| Só se uma configuração estiver preenchida | Condição com a regra **Preenchida** |
| Mensal | Tipo **Mensal**: dia e horários |
| A cada N minutos (inclusive 90) | Tipo **A cada N minutos**, contados desde a meia-noite |
| Antes ou depois de um horário | **Desvio** em minutos |
| Ligar ou desligar por configuração | **Condição**: chave `tasks.*` de Tools > Config e o valor esperado |
| Horário vindo da configuração | No campo, escrever `config:tasks.x` |
| Só em certos ambientes | **Ambiente**: `production` |

Com `IMPORT_DEMO_DATA=true`, o `db:seed` cria um exemplo de cada (nomes começados por "Exemplo:").

## Versões

`MAIOR.MENOR.CORREÇÃO`: correção = só arranjos; menor = funcionalidade nova; maior = muda a instalação ou quebra
clientes da API. Cada entrega tem a tag `vX.Y.Z` (no Admin Base, `base-vX.Y.Z`), o mesmo número em `APP_VERSION` e uma entrada no CHANGELOG.

## Onde mexer

| Para | Ficheiro |
|---|---|
| Papéis, permissões e menu | `web/config/acl.php` (depois `php artisan db:seed`) |
| Cores e CSS | `web/public/css/brand.css` |
| Ícone | `web/public/images/icon.png` e `web/public/favicon.ico` |
| Comandos que podem ser agendados | `web/config/scheduler.php` |
| Criar um controlo | [docs/NOVO-CONTROLO.md](docs/NOVO-CONTROLO.md) |

## Aviso de segurança conhecido

`composer audit` aponta um aviso sem correção no `encore/laravel-admin` (envio arbitrário de ficheiros).
Dê acesso ao painel só a pessoas de confiança e valide o tipo em todos os campos de upload
(`->rules('image')` ou `->rules('mimes:pdf')`).
