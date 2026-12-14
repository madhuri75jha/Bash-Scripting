#!/bin/bash

sudo systemctl is-active --quiet nginx

if [ $? -ne 0 ]; then
	echo "Alert: Nginx is down! Attempting to restart the service..."
	sudo systemctl restart nginx
	
	if [ $? -eq 0 ]; then
		echo "Success: Nginx has been recovered and is back online."
		sudo systemctl status nginx --no-pager
	else
		echo "Critical Error: Failed to restart Nginx. Manual intervention required!"
	fi
else
	echo "Status OK: Nginx is running normally."
fi	
