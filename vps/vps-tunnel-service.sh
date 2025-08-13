#!/bin/bash
# vps-tunnel-service.sh

# Création du service pour forwarder les ports locaux vers le tunnel SSH
cat <<EOF | sudo tee /etc/systemd/system/local-forward.service
[Unit]
Description=Forward local ports to SSH tunnel
After=network.target

[Service]
User=vps_utilisateur
ExecStart=/usr/bin/ssh -i /home/vps_utilisateur/.ssh/local_server_key -p 2222 -N -L 8080:localhost:80 -L 2525:localhost:25 localhost
Restart=always
RestartSec=10

[Install]
WantedBy=multi-user.target
EOF

# Activation et démarrage du service
sudo systemctl daemon-reload
sudo systemctl enable local-forward.service
sudo systemctl start local-forward.service