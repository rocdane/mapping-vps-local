#!/bin/bash
# vps-mail-proxy.sh

# Installation des outils nécessaires
sudo apt install -y postfix

# Configuration de Postfix comme relais
sudo postconf -e "relayhost = [localhost]:2525"
sudo postconf -e "mynetworks = 127.0.0.0/8 [::1]/128"
sudo postconf -e "inet_interfaces = all"

# Redémarrage de Postfix
sudo systemctl restart postfix

# Ouverture des ports mail dans le pare-feu
sudo ufw allow 25
sudo ufw allow 587
sudo ufw allow 465
sudo ufw allow 993
sudo ufw allow 143