FROM php:8.3-fpm-alpine AS app-prep
WORKDIR /var/www/html
COPY app/ /var/www/html/

FROM php:8.3-fpm-alpine AS runtime
RUN apk add --no-cache libpq-dev \
    && docker-php-ext-install pdo pdo_mysql \
    && rm -rf /var/cache/apk/*

WORKDIR /var/www/html
COPY --from=app-prep --chown=www-data:www-data /var/www/html /var/www/html

RUN sed -i 's|^listen = .*|listen = 9000|' /usr/local/etc/php-fpm.d/www.conf

USER www-data
EXPOSE 9000
CMD ["php-fpm", "-F"]
