# Shared base for every JKL Technology website: Apache + PHP 8.4 (mod_php).
# Site repos do:  FROM ghcr.io/jkl-technology/site-base:8.4  +  COPY their files.
FROM php:8.4-apache

# msmtp: PHP mail() relays through the SMTP server configured in /etc/msmtprc (mounted at run time)
RUN apt-get update \
 && apt-get install -y --no-install-recommends msmtp ca-certificates \
 && rm -rf /var/lib/apt/lists/* \
 && docker-php-ext-install mysqli pdo_mysql opcache \
 && cp "$PHP_INI_DIR/php.ini-production" "$PHP_INI_DIR/php.ini" \
 && a2enmod rewrite headers expires remoteip

COPY php.ini    /usr/local/etc/php/conf.d/zz-site.ini
COPY apache.conf /etc/apache2/conf-enabled/zz-site.conf
