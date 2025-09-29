#!/bin/bash

LAN_IFACE="cek di ip a"
WIFI_IFACE="wlan0"
SSID="tolong ganti dengan nama wifimu"

LAN_STATE=$(cat /sys/class/net/$LAN_IFACE/operstate)

if [[ "$LAN_STATE" == "up" ]]; then
    echo "[INFO] LAN ($LAN_IFACE) is UP. Disconnecting WiFi ($WIFI_IFACE)..."
    iwctl station $WIFI_IFACE disconnect
else
    echo "[INFO] LAN ($LAN_IFACE) is DOWN. Connecting WiFi ($WIFI_IFACE) to SSID $SSID..."
    iwctl station $WIFI_IFACE connect "$SSID"
fi
