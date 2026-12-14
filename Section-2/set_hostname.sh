#!/bin/bash
# Set a clean, permanent hostname for the server
NEW_HOSTNAME=$1
CURRENT_HOSTNAME=$(hostname)
echo "Current hostname: $CURRENT_HOSTNAME"
echo "Updating hostname to $NEW_HOSTNAME..."

sudo hostnamectl set-hostname "$NEW_HOSTNAME"

echo "Hostname updated! Refreshing shell..."
exec bash
