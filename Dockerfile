# Example Dockerfile for Apache with PHP
# FROM php:8.2-apache
# COPY . /var/www/public

# CMD ["apache2-foreground"]


FROM php:7.4-apache

RUN apt-get update && apt-get install -y  \
    git \
    curl \
    zip \
    unzip \
    libfreetype6-dev \
    libjpeg-dev \
    libpng-dev \
    libwebp-dev \
    --no-install-recommends \
    && docker-php-ext-enable opcache \
    && docker-php-ext-configure gd --with-freetype --with-jpeg \
    && docker-php-ext-install pdo_mysql -j$(nproc) gd \
    && apt-get autoclean -y \
    && rm -rf /var/lib/apt/lists/*

ENV APACHE_DOCUMENT_ROOT=/var/www/
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/sites-available/*.conf
RUN sed -ri -e 's!/var/www/!${APACHE_DOCUMENT_ROOT}!g' /etc/apache2/apache2.conf /etc/apache2/conf-available/*.conf

# add composer
# COPY --from=composer:2.2.25 /usr/bin/composer /usr/local/bin/composer

RUN a2enmod rewrite headers
