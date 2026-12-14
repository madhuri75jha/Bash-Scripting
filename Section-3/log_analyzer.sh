#!/bin/bash

LOG_FILE="server.log"

echo "--- SYSTEM ERROR REPORT ---" 
grep -E "^\[ERROR\]|^\[CRITICAL\]" "$LOG_FILE" > failed_events.txt 
cat failed_events.txt

echo "--- SUSPICIOUS IP ADDRESSES ---" 
grep -E -o "[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+" failed_events.txt
