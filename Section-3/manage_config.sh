#!/bin/bash
CONFIG="/var/www/webapp/config.ini"

echo "Updating production IP address..."
sed -i.bak 's/127.0.0.1/192.168.10.50/g' "$CONFIG"

echo "Updating database password..."
sed -i 's/temp_pass/SecureProd2026/g' "$CONFIG"

echo "Configuration successfully updated!"
