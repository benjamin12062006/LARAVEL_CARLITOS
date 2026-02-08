FROM composer:latest
RUN addgroup -g 1000 -S laravel && adduser -S -G laravel -u 1000 -s /bin/sh laravel
USER laravel
WORKDIR /var/www/html
ENTRYPOINT [ "composer", "--ignore-platform-reqs" ] 

#  composer sirve para instalar las dependencias de Laravel, por lo que no es necesario exponer ningún puerto ni iniciar un servidor. El contenedor se utilizará principalmente para ejecutar comandos de Composer dentro del proyecto Laravel.
