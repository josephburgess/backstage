#!/bin/bash

set -e

apt update
apt install -y docker.io docker-compose nginx certbot python3-certbot-nginx ufw

ufw allow OpenSSH
ufw allow 'Nginx Full'
ufw --force enable

systemctl enable --now docker

mkdir -p /var/www/joeburgess-dev
mkdir -p /var/www/breeze
mkdir -p /var/www/joeburgess-dev/data
mkdir -p /var/www/breeze/data

bash /tmp/configure_docker.sh
bash /tmp/configure_nginx.sh
# bash /tmp/setup_ssl.sh
