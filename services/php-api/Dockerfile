# Held at 8.5: phpredis 6.3.0 does not compile against PHP 8.6.
FROM docker.io/library/php:8.5.14-fpm-alpine

RUN apk add --no-cache libpq \
 && apk add --no-cache --virtual .build-deps postgresql-dev \
 && mkdir -p /usr/src/php/ext/redis \
 && curl -fsSL https://github.com/phpredis/phpredis/archive/refs/tags/6.3.0.tar.gz \
    | tar -xz --strip-components=1 -C /usr/src/php/ext/redis \
 && docker-php-ext-install -j"$(nproc)" pdo_pgsql redis \
 && apk del .build-deps

WORKDIR /app
COPY . .
EXPOSE 9000
