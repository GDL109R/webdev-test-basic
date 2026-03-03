# Use the official PHP Apache image
FROM php:8.2-apache

# Install extensions to connect to MySQL (required for PHP)
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Copy all files from your local './web' folder to the container's web root
COPY ./web /var/www/html/

# Enable Apache mod_rewrite (optional, but commonly needed)
RUN a2enmod rewrite