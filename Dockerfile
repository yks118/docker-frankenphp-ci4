FROM dunglas/frankenphp:latest

RUN install-php-extensions \
  mbstring \
  gd \
  exif \
  curl \
  xml \
  dom \
  simplexml \
  bcmath \
  mysqli \
  pdo_mysql \
  intl \
  redis \
  zip

RUN { \
  echo 'date.timezone = Asia/Seoul'; \
  echo 'memory_limit = 128M'; \
  echo 'upload_max_filesize = 20M'; \
  echo 'post_max_size = 20M'; \
  echo 'opcache.enable = 1'; \
  echo 'opcache.memory_consumption = 128'; \
  echo 'opcache.max_accelerated_files = 10000'; \
  echo 'opcache.validate_timestamps = 0'; \
  } > /usr/local/etc/php/conf.d/custom-ci4.ini
