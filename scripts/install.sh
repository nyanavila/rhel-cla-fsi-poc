#!/bin/bash
# RHEL CLA FSI POC - Install Script
set -e

echo "[1/4] Installing command-line-assistant..."
sudo dnf install command-line-assistant -y

echo "[2/4] Configuring CLA endpoint..."
sudo mkdir -p /etc/xdg/command-line-assistant
sudo cp ../config/config.toml /etc/xdg/command-line-assistant/config.toml

echo "[3/4] Installing audit wrapper..."
cp scripts/secure-c.sh $HOME/.local/bin/secure-c
chmod +x $HOME/.local/bin/secure-c

echo "[4/4] Restarting clad..."
sudo systemctl restart clad
sudo systemctl status clad

echo "Done! Test with: secure-c 'how do I check disk health?'"
