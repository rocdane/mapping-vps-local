#!/bin/bash
# local-server-setup.sh

# Mise à jour du système
sudo apt update && sudo apt upgrade -y

# Installation des paquets requis
sudo apt install -y openssh-server autossh

# Configuration de l'accès SSH pour le VPS
echo "PermitRootLogin no" | sudo tee -a /etc/ssh/sshd_config
echo "PasswordAuthentication no" | sudo tee -a /etc/ssh/sshd_config
echo "AllowUsers votre_utilisateur" | sudo tee -a /etc/ssh/sshd_config
sudo systemctl restart sshd

# Génération des clés SSH (si pas déjà fait)
ssh-keygen -t ed25519 -f ~/.ssh/vps_tunnel_key -N ""

# Afficher la clé publique à copier sur le VPS
echo "Copiez cette clé publique dans ~/.ssh/authorized_keys sur le VPS:"
cat ~/.ssh/vps_tunnel_key.pub

# Création du service systemd pour le tunnel persistant
cat <<EOF | sudo tee /etc/systemd/system/ssh-tunnel.service
[Unit]
Description=Persistent SSH Tunnel to VPS
After=network.target

[Service]
User=votre_utilisateur
ExecStart=/usr/bin/autossh -M 0 -o "ServerAliveInterval 30" -o "ServerAliveCountMax 3" -N -R 2222:localhost:22 -i /home/votre_utilisateur/.ssh/vps_tunnel_key vps_utilisateur@domaine.example.com
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# Activation et démarrage du service
sudo systemctl daemon-reload
sudo systemctl enable ssh-tunnel.service
sudo systemctl start ssh-tunnel.service