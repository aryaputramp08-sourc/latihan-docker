
# Stage 1: Build ekstensi PHP PostgreSQL
FROM php:8.3.30-apache-bookworm AS builder

RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq-dev \
    && docker-php-ext-install pdo_pgsql \
    && rm -rf /var/lib/apt/lists/*

# Stage 2: Image aplikasi
FROM php:8.3.30-apache-bookworm AS runtime

# Library PostgreSQL untuk menjalankan ekstensi
RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq5 \
    && rm -rf /var/lib/apt/lists/*

# Salin ekstensi dari builder
COPY --from=builder /usr/local/lib/php/extensions/ /usr/local/lib/php/extensions/
COPY --from=builder /usr/local/etc/php/conf.d/ /usr/local/etc/php/conf.d/

# Konfigurasi Apache menggunakan port 8080
RUN sed -i 's/Listen 80/Listen 8080/' /etc/apache2/ports.conf \
    && sed -i 's/<VirtualHost \*:80>/<VirtualHost *:8080>/' /etc/apache2/sites-available/000-default.conf \
    && a2enmod rewrite \
    && mkdir -p /var/run/apache2 /var/lock/apache2 \
    && chown -R www-data:www-data /var/www/html /var/run/apache2 /var/lock/apache2 /var/log/apache2

RUN apt-get update && apt-get upgrade -y \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Arahkan URL yang tidak memiliki file fisik ke index.php
RUN printf '\nFallbackResource /index.php\n' >> /etc/apache2/sites-available/000-default.conf

# Salin aplikasi
COPY --chown=www-data:www-data app/ /var/www/html/

# Gunakan pengguna non-root
USER www-data

EXPOSE 8080

# Pemeriksaan kesehatan
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=3 \
    CMD php -r "exit(@file_get_contents('http://127.0.0.1:8080/health') !== false ? 0 : 1);"

CMD ["apache2-foreground"]

