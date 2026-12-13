# Imagem da aplicacao web do sugoigame (PHP 8.3 + Apache)
FROM php:8.3-apache

RUN apt-get update \
 && apt-get install -y --no-install-recommends \
      libpng-dev libjpeg62-turbo-dev libfreetype6-dev \
      libzip-dev libxml2-dev libcurl4-openssl-dev libonig-dev libicu-dev \
 && docker-php-ext-configure gd --with-freetype --with-jpeg \
 && docker-php-ext-install -j"$(nproc)" mysqli gd mbstring curl xml zip intl \
 && a2enmod rewrite \
 && rm -rf /var/lib/apt/lists/*

# O codigo antigo emite espacos/quebras de linha ao incluir alguns arquivos
# de Funcoes/ antes de session_start()/header(). Sem php.ini, a imagem
# php:apache roda com output_buffering=0 e isso quebra sessao e redirect
# ("headers already sent"). 4096 e o padrao do php.ini de producao.
# display_errors=Off (com log_errors=On) tambem e o comportamento de
# producao: o codigo antigo gera warnings benignos no PHP 8 (array offset
# on false/null sem tripulacao, chaves vazias de Yonkou/Almirantes) que
# nao devem aparecer na tela; continuam registrados em docker compose logs web.
RUN printf 'output_buffering = 4096\ndisplay_errors = Off\ndisplay_startup_errors = Off\nlog_errors = On\nshort_open_tag = Off\n' > "$PHP_INI_DIR/conf.d/sugoigame.ini"

# DocumentRoot = public/
ENV APACHE_DOCUMENT_ROOT=/var/www/html/public
RUN sed -ri -e 's!/var/www/html!${APACHE_DOCUMENT_ROOT}!g' \
      /etc/apache2/sites-available/*.conf /etc/apache2/apache2.conf /etc/apache2/conf-available/*.conf \
 && printf '<Directory /var/www/html/public>\n    AllowOverride All\n    Require all granted\n</Directory>\n' \
      > /etc/apache2/conf-available/sugoigame.conf \
 && a2enconf sugoigame

COPY public/ /var/www/html/public/
COPY servers/ /var/www/html/servers/
COPY scripts/ /var/www/html/scripts/
RUN mkdir -p /var/www/html/public/Logs \
 && chown -R www-data:www-data /var/www/html/public/Logs \
 && chmod -R a+rX /var/www/html

EXPOSE 80
