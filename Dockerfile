FROM php:8.2-apache

RUN docker-php-ext-install mysqli

COPY php.index /var/www/html/index.php
