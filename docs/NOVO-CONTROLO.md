# Como criar um novo controlo

Use Clientes como modelo. Caminhos relativos a `web/`.

| Passo | Copiar de |
|---|---|
| 1. Migration | `database/migrations/2026_12_24_000001_create_customers_table.php` |
| 2. Model, com as regras de validação | `app/Models/Customer.php` |
| 3. Enum de estado (se precisar) | `app/Enums/CustomerStatus.php` |
| 4. Controller do painel | `app/Admin/Controllers/CustomerController.php` |
| 5. Rota do painel | `app/Admin/routes.php` |
| 6. Permissão e menu | `config/acl.php` |
| 7. Traduções | `resources/lang/{en,es,pt,pt-BR}/base.php` |
| 8. API (opcional) | `app/Http/Controllers/Api/v1/CustomerController.php`, `app/Http/Requests/CustomerRequest.php`, `app/Http/Resources/CustomerResource.php` e `routes/api.php` |
| 9. Grupo na documentação (opcional) | `config/l5-swagger.php` |

Depois:

```sh
docker compose exec app php artisan migrate
docker compose exec app php artisan db:seed
docker compose restart queue    # sempre que mudar um Job ou comando
```

Na rota da API, mantenha `api.permission:<slug>` para a API respeitar o ACL.
