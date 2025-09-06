# syntax=docker/dockerfile:1
ARG PHP_VERSION=8.3
FROM php:${PHP_VERSION}-fpm

# System deps & PHP extensions (incluye SQLite y lo básico para Symfony/Laravel)
RUN apt-get update && apt-get install -y     git unzip curl nano sqlite3 libsqlite3-dev     libpq-dev libzip-dev libicu-dev libonig-dev libxml2-dev libssl-dev     libjpeg-dev libpng-dev libwebp-dev libfreetype6-dev libxslt1-dev     && docker-php-ext-configure gd --with-jpeg --with-freetype --with-webp     && docker-php-ext-install -j$(nproc) pdo_mysql pdo_pgsql pdo_sqlite sqlite3 zip intl gd opcache bcmath xsl     && pecl install xdebug     && docker-php-ext-enable opcache     && rm -rf /var/lib/apt/lists/*

# Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Opcional: config PHP dev mínima
RUN echo "display_errors=On
error_reporting=E_ALL
memory_limit=512M
upload_max_filesize=64M
post_max_size=64M
date.timezone=UTC
" > /usr/local/etc/php/conf.d/zz-dev.ini

WORKDIR /var/www/html
