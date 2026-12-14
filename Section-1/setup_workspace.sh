#!/bin/bash
# Create secure directories
mkdir -p new_project/src
mkdir -p new_project/logs
sudo chown -R ubuntu:backend_developers new_project
sudo chmod -R 770 new_project
echo "Secure workspace successfully provisioned!!!"
