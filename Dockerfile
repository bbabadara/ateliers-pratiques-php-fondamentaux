FROM php:8.2-apache

# Activer les extensions PHP nécessaires
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Activer le module rewrite d'Apache
RUN a2enmod rewrite

WORKDIR /var/www/html
