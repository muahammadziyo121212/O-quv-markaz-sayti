FROM php:8.2-apache
RUN apt-get update && apt-get install -y libsqlite3-dev python3 && docker-php-ext-install pdo_sqlite && rm -rf /var/lib/apt/lists/*
RUN sed -i '/<Directory \/var\/www\/>/,/<\/Directory>/ s/AllowOverride None/AllowOverride All/' /etc/apache2/apache2.conf
WORKDIR /build
COPY oquv-markaz.php .
RUN php oquv-markaz.php && cp -a oquv-markaz/. /var/www/html/ && rm -rf /build \
 && mkdir -p /var/www/html/data && chown -R www-data:www-data /var/www/html
ENV ADMIN_USER=admin ADMIN_PASS=admin123
CMD sed -i "s/Listen 80/Listen ${PORT:-80}/" /etc/apache2/ports.conf && sed -i "s/:80>/:${PORT:-80}>/" /etc/apache2/sites-enabled/000-default.conf && apache2-foreground
