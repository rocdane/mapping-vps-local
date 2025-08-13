#!/bin/bash

# Mise à jour du système
sudo apt update && sudo apt upgrade -y

# Création de l'utilisateur tunnel
adduser tunneluser --system --group --shell /usr/sbin/nologin
mkdir -p /home/tunneluser/.ssh
chown tunneluser:tunneluser /home/tunneluser/.ssh
chmod 700 /home/tunneluser/.ssh

# Installation des paquets requis
sudo apt install -y openssh-server ufw nginx certbot python3-certbot-nginx

# Configuration de SSH
echo "Port 2222" | sudo tee -a /etc/ssh/sshd_config
echo "PermitRootLogin no" | sudo tee -a /etc/ssh/sshd_config
echo "PasswordAuthentication no" | sudo tee -a /etc/ssh/sshd_config
echo "GatewayPorts yes" | sudo tee -a /etc/ssh/sshd_config
sudo systemctl restart sshd

# Configuration du pare-feu
sudo ufw allow 22
sudo ufw allow 80
sudo ufw allow 443
sudo ufw allow 2222
sudo ufw enable

# Ajout de la clé publique du serveur local
mkdir -p ~/.ssh
echo "COLLER_LA_CLE_PUBLIQUE_DU_SERVEUR_LOCAL_ICI" >> ~/.ssh/authorized_keys
chmod 600 ~/.ssh/authorized_keys

# Script de vérification
cp check_tunnel.sh /usr/local/bin/
chmod +x /usr/local/bin/check_tunnel.sh
(crontab -l ; echo "*/5 * * * * /usr/local/bin/check_tunnel.sh") | crontab -

echo "Installation terminée. Redémarrage recommandé."