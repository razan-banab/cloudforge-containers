FROM php:8.4-apache
WORKDIR  /var/www/html/
COPY app/ /var/www/html
RUN docker-php-ext-install mysqli
