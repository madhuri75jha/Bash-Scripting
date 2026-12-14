#!/bin/bash

echo "=== Daily Disk Analytics ==="
echo "Date: $(date +%F)"
echo "----------------------------"

df -h | grep "^/dev" | awk '{print "Drive: " $1 " | Capacity: " $2 " | Used: " $5}'

echo "------------------------------"



