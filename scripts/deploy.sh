#!/bin/bash

cd /var/www/html

# Reset any old changes
git reset --hard
git clean -fd

# Install Laravel dependencies
composer install --no-interaction --optimize-autoloader

# Set permissions
sudo chown -R www-data:www-data /var/www/html
sudo chmod -R 755 /var/www/html

# Restart PHP-FPM & Nginx
sudo systemctl restart php8.3-fpm
sudo systemctl restart nginx