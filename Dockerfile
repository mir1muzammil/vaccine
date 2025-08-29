# Use the official PHP image with Apache
FROM php:8.2-apache

# Install PHP extensions for MySQL
RUN docker-php-ext-install mysqli pdo pdo_mysql

# Enable Apache mod_rewrite (good for clean URLs, optional)
RUN a2enmod rewrite

# Copy your entire project into the container's web root
COPY . /var/www/html/

# Set permissions (optional but helpful)
RUN chown -R www-data:www-data /var/www/html

# Expose port 80 to the web
EXPOSE 80
