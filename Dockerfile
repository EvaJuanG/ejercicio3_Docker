FROM debian:latest

RUN apt-get update && apt-get install -y \
    apache2 \
    php \
    libapache2-mod-php \
    vim \
    nano \
    net-tools \
    && rm -rf /var/lib/apt/lists/*

RUN a2enmod ssl

COPY web1/public_html/ /var/www/html/
COPY web1/tls/certs/ca_web1.crt /etc/ssl/certs/
COPY web1/tls/private/ca_web1.key /etc/ssl/private/
COPY web1.com.conf /etc/apache2/sites-available/000-default.conf

CMD ["/usr/sbin/apache2ctl", "-D", "FOREGROUND"]
