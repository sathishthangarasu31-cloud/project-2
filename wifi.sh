#!/bin/bash

echo "===== WIFI PASSWORD VIEWER ====="

echo ""
echo "SAVED WIFI NETWORKS:"

nmcli -t -f NAME,TYPE connection show |
while IFS=: read -r name type
do
    if [ "$type" = "802-11-wireless" ]; then

        echo ""
        echo "WiFi Name: $name"

        sudo nmcli --show-secrets \
        -g 802-11-wireless-security.psk \
        connection show "$name"

    fi
done
