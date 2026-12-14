#!/bin/bash
NEW_USER=$1
DEPT=$2

sudo groupadd -f $DEPT
sudo useradd -m -g $DEPT $NEW_USER

echo "Success! The account for $NEW_USER has been provisioned in the $DEPT department."
