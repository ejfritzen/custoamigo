#!/bin/sh
# Publica o app web dentro do servidor: http://<servidor>:8180/ (o painel continua em /admin).
# Correr de novo sempre que o app mudar. A pasta web/public/app e gerada, nao vai para o git.
set -e
cd "$(dirname "$0")"
docker compose run --rm -v "$PWD/../web/public:/public" flutter sh -c '
    flutter build web --release --no-web-resources-cdn --base-href /app/ &&
    rm -rf /public/app && cp -r build/web /public/app &&
    { cp dist/custoamigo.apk /public/app/ 2>/dev/null || true; } &&
    chown -R "$OWNER" /public/app'
