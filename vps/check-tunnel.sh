#!/bin/bash

# Vérifie si le tunnel est actif et le relance si nécessaire
LOG_FILE="/var/log/ssh_tunnel.log"
TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")

if ! pgrep -f "ssh -NT -o ServerAliveInterval=60 -o ExitOnForwardFailure=yes -R 2222:localhost:22" > /dev/null; then
    echo "[$TIMESTAMP] Tunnel SSH down, restarting..." >> $LOG_FILE
    systemctl restart ssh_tunnel.service >> $LOG_FILE 2>&1
fi