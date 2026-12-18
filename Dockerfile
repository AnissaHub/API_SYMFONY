
FROM php:8.2-apache

WORKDIR /var/www

# Installer les dépendances système et extensions PHP
RUN apt-get update && apt-get install -y \
    git \
    unzip \
    libicu-dev \
    libzip-dev \
    libxml2-dev \
    && docker-php-ext-install \
    pdo \
    pdo_mysql \
    intl \
    zip \
    ctype \
    xml \
    && a2enmod rewrite \
    && rm -rf /var/lib/apt/lists/*

# Installer Composer
COPY --from=composer:2 /usr/bin/composer /usr/bin/composer

# Configurer Apache pour servir le dossier public/
ENV APACHE_DOCUMENT_ROOT=/var/www/public

RUN sed -ri 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/sites-available/000-default.conf \
    && sed -ri 's!/var/www/!${APACHE_DOCUMENT_ROOT}!g' \
    /etc/apache2/apache2.conf

# Envoyer les requêtes vers index.php si le fichier demandé n'existe pas
RUN printf '%s\n' \
    '<Directory /var/www/public>' \
    '    Require all granted' \
    '    AllowOverride None' \
    '    FallbackResource /index.php' \
    '</Directory>' \
    > /etc/apache2/conf-available/symfony.conf \
    && a2enconf symfony

# Copier le projet
COPY . .

# Installer uniquement les dépendances de production
ENV APP_ENV=prod
ENV APP_DEBUG=0
ENV COMPOSER_MEMORY_LIMIT=-1

RUN composer install \
    --no-dev \
    --optimize-autoloader \
    --no-interaction \
    --no-scripts

# Permissions Symfony
RUN mkdir -p var/cache var/log \
    && chown -R www-data:www-data var

EXPOSE 80
