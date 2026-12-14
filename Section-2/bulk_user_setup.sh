#!/bin/bash
if [ "$EUID" -ne 0 ]; then
	echo "Error: Please run this script with sudo." 
    	exit 1
fi

INPUT_FILE="users.csv"
if [ ! -f "$INPUT_FILE" ]; then
	echo "Error: $INPUT_FILE not found!"
	exit 1
fi

while IFS=',' read -r USERNAME DEPT PASSWORD; do
	echo "Provisioning account for $USERNAME..."
	groupadd -f "$DEPT"
	useradd -m -g "$DEPT" "$USERNAME"
	echo "$USERNAME:$PASSWORD" | chpasswd
	echo "Success: $USERNAME added to $DEPT."
	echo "----------------------------------"
done < "$INPUT_FILE"
	
