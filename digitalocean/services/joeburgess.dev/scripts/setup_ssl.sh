#!/bin/bash

sleep 30
certbot --nginx -d joeburgess.dev -d www.joeburgess.dev -d joeburgess.dev -d www.joeburgess.dev --non-interactive --agree-tos --email josephburgess@gmail.com
certbot --nginx -d breeze.joeburgess.dev -d breeze.joeburgess.dev --non-interactive --agree-tos --email josephburgess@gmail.com
