FROM php:8.3.36-apache AS php

RUN apt-get update && apt-get install -y libssh2-1-dev libzip-dev unzip libpq-dev libpng-dev libcurl4-gnutls-dev libxml2-dev libmagickwand-dev imagemagick nodejs npm rsync postgresql-client
RUN apt-get update && apt-get install -y gnupg2 curl apt-transport-https ca-certificates libltdl-dev libtool-bin build-essential
# GD com JPEG e WebP (as fotos sao recodificadas no upload)
RUN apt-get update && apt-get install -y libjpeg62-turbo-dev libfreetype6-dev libwebp-dev && docker-php-ext-configure gd --with-jpeg --with-webp --with-freetype
RUN docker-php-ext-install pdo pdo_pgsql bcmath soap intl pgsql exif sockets gd zip
# imagick (sem versao fixa: a 3.7.0 nao compila no PHP 8.3) e ssh2 via PECL. SQL Server (sqlsrv) nao e usado e nao existe para PHP >= 8.1.
RUN pecl install imagick ssh2-1.4.1 && docker-php-ext-enable imagick ssh2

WORKDIR /var/www



# Install dos2unix for Windows Adaptation
RUN apt-get update && apt-get install -y dos2unix

COPY --from=composer:2 /usr/bin/composer /usr/bin/composer
COPY docker/entrypoint.sh /usr/local/bin/app-entrypoint
RUN dos2unix /usr/local/bin/app-entrypoint && chmod +x /usr/local/bin/app-entrypoint

ENV PORT=80

ENTRYPOINT [ "app-entrypoint" ]
