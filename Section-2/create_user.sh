#!/bin/bash
read -p "Enter the new employee username: " NEW_USER
read -p "Enter the department group: " DEPT

sudo groupadd -f $DEPT
sudo useradd -m -g $DEPT $NEW_USER

echo "Success! The account for $NEW_USER has been provisioned in the $DEPT department."
