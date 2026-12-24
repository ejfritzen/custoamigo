#!/bin/bash
set -e

[ -f vendor/autoload.php ] || composer install --no-progress --no-interaction
[ -f .env ] || cp .env.example .env
grep -q '^APP_KEY=base64:' .env || php artisan key:generate

until pg_isready -q -h pgsql -p 5432 -U postgres; do sleep 1; done

if [ "${CONTAINER_ROLE:-app}" = "scheduler" ]; then
    exec php artisan schedule:work
fi

if [ "${CONTAINER_ROLE:-app}" = "queue" ]; then
    # o app ja migrou (healthcheck): a fila nao corre migrate, para nao haver corrida num banco novo
    exec php artisan queue:work database --queue=high,medium,low --sleep=1 --tries=1 --timeout=0
fi

php artisan config:clear
php artisan migrate --force
php artisan l5-swagger:generate --all
php artisan db:seed --force
# chaves do Passport (storage/*.key), so na primeira vez
[ -f storage/oauth-private.key ] || php artisan passport:keys
php artisan storage:link 2>/dev/null || true

exec php artisan serve --host=0.0.0.0 --port="${PORT:-80}"
