#!/bin/bash

echo "[INSTALLER] Memulai instalasi Manage WiFi..."

# Copy network config
sudo cp 10-enp0s25.network /etc/systemd/network/10-enp0s25.network

# Copy skrip
sudo cp manage-wifi-based-on-lan.sh /usr/local/bin/manage-wifi-based-on-lan.sh
sudo chmod +x /usr/local/bin/manage-wifi-based-on-lan.sh

# Buat service
sudo tee /etc/systemd/system/manage-wifi.service > /dev/null <<EOF
[Unit]
Description=Manage WiFi based on LAN connection
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
ExecStart=/usr/local/bin/manage-wifi-based-on-lan.sh

[Install]
WantedBy=multi-user.target
EOF

# Reload systemd dan enable service
sudo systemctl daemon-reexec
sudo systemctl daemon-reload
sudo systemctl enable manage-wifi.service
sudo systemctl start manage-wifi.service

echo "[INSTALLER] Instalasi selesai. Silakan reboot untuk memastikan service berjalan otomatis."
