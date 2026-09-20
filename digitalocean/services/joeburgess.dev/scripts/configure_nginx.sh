#!/bin/bash

cat >/etc/nginx/sites-available/joeburgess.dev <<'NGINX'
server {
    listen 80;
    listen [::]:80;
    server_name joeburgess.dev www.joeburgess.dev;

    location / {
        proxy_pass http://127.0.0.1:8081;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
NGINX

cat >/etc/nginx/sites-available/breeze.joeburgess.dev <<'NGINX'
server {
    listen 80;
    listen [::]:80;
    server_name breeze.joeburgess.dev;

    location / {
        proxy_pass http://127.0.0.1:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
NGINX

ln -sf /etc/nginx/sites-available/joeburgess.dev /etc/nginx/sites-enabled/
ln -sf /etc/nginx/sites-available/breeze.joeburgess.dev /etc/nginx/sites-enabled/
rm -f /etc/nginx/sites-enabled/default

nginx -t && systemctl restart nginx
