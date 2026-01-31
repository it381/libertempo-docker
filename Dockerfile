FROM php:7.4-apache-bullseye

RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libpng-dev \
    libonig-dev \
    libxml2-dev \
    libldap2-dev \
    zip \
    curl \
    && docker-php-ext-configure ldap --with-libdir=lib/aarch64-linux-gnu \
    && docker-php-ext-install mysqli pdo pdo_mysql ldap \
    && rm -rf /var/lib/apt/lists/*

RUN a2enmod rewrite

# Installer Composer
RUN curl -sS https://getcomposer.org/installer | php -- --install-dir=/usr/local/bin --filename=composer

# Cloner Libertempo
RUN git clone https://github.com/libertempo/libertempo.git /var/www/html

# Installer les dépendances PHP via Composer
WORKDIR /var/www/html
RUN composer install --no-dev --optimize-autoloader

# Permissions correctes
RUN chown -R www-data:www-data /var/www/html && chmod -R 755 /var/www/html

EXPOSE 80

CMD ["apache2-foreground"]
