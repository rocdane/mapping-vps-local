#!/bin/bash
# vps-nginx-proxy.sh

# Création de la configuration Nginx de base
cat <<EOF | sudo tee /etc/nginx/sites-available/domaine.example.com
server {
    listen 80;
    server_name domaine.example.com;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
    }
}
EOF

# Activation du site
sudo ln -s /etc/nginx/sites-available/domaine.example.com /etc/nginx/sites-enabled/
sudo nginx -t && sudo systemctl reload nginx

# Obtention du certificat SSL
sudo certbot --nginx -d domaine.example.com --non-interactive --agree-tos -m votre@email.com

# Configuration finale avec SSL
cat <<EOF | sudo tee /etc/nginx/sites-available/domaine.example.com
server {
    listen 80;
    server_name domaine.example.com;
    return 301 https://\$host\$request_uri;
}

server {
    listen 443 ssl;
    server_name domaine.example.com;

    ssl_certificate /etc/letsencrypt/live/domaine.example.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/domaine.example.com/privkey.pem;
    include /etc/letsencrypt/options-ssl-nginx.conf;
    ssl_dhparam /etc/letsencrypt/ssl-dhparams.pem;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;
        proxy_http_version 1.1;
        proxy_set_header Upgrade \$http_upgrade;
        proxy_set_header Connection "upgrade";
    }
}
EOF

# Rechargement de Nginx
sudo nginx -t && sudo systemctl reload nginx

# Création d'un cron pour le renouvellement automatique des certificats
(crontab -l 2>/dev/null; echo "0 12 * * * /usr/bin/certbot renew --quiet") | crontab -