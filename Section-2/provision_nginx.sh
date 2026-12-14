#!/bin/bash
clear
if [ "$EUID" -ne 0 ]; then
	echo "Error: Please run this script with sudo or as root."
	exit 1
fi

echo "Updating package lists..."
apt update -y

echo "Installing Nginx..."
apt install nginx -y

echo "Deploying custom landing page..."
echo "<html><body><h1>Hello Thinknyx!!! The server is live.</h1></body></html>" > /var/www/html/index.html

systemctl enable nginx
systemctl start nginx
echo "Provisioning complete! Web server is up & Running."
