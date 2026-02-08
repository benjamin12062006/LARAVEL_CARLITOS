FROM php:8.3-fpm-alpine
WORKDIR /var/www/html
COPY backend/ .
RUN docker-php-ext-install pdo pdo_mysql
RUN addgroup -g 1000 -S laravel \
    && adduser -S -G laravel -u 1000 -s /bin/sh laravel \
    && chown -R laravel:laravel /var/www/html

USER laravel
