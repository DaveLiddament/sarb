ARG PHP_VERSION
FROM php:${PHP_VERSION}cli

# Increase memory limit
RUN echo 'memory_limit = -1' >> /usr/local/etc/php/conf.d/docker-php-memlimit.ini

# install Composer
COPY ./docker/composer.sh /root/

RUN <<EOF
set -eux;
apt-get update;
apt-get install -y  \
    git  \
    libtool  \
    zip;
# mbstring (needed by PHPUnit) is no longer bundled in the PHP 8.6+ images
if ! php -m | grep -qi '^mbstring$'; then
    apt-get install -y libonig-dev;
    docker-php-ext-install mbstring;
fi
rm -rf /var/lib/apt/lists/*;
cd /root/;
chmod 755 composer.sh;
/root/composer.sh;
mv /root/composer.phar /usr/local/bin/composer;
rm /root/composer.sh;
EOF

# install Xdebug (using PIE, as PECL is no longer shipped in the PHP 8.6+ images)
ARG XDEBUG_ENABLED=1
# Override to pick a specific (e.g. pre-release) Xdebug for PHP versions without a stable release yet.
ARG XDEBUG_PACKAGE=xdebug/xdebug

COPY --from=ghcr.io/php/pie:bin /pie /usr/local/bin/pie

RUN <<EOF
set -eux;
if [ $XDEBUG_ENABLED -eq 1 ]; then
    pie install "$XDEBUG_PACKAGE";
fi
EOF

# Sort out git
RUN git config --system --add safe.directory /app

WORKDIR /app/
