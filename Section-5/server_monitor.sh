#!/bin/bash

DISK_THRESHOLD=80
CPU_THRESHOLD=75
LOG_FILE="$HOME/server_monitor.log"
HOSTNAME=$(hostname)

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

DISK_USAGE=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
CPU_USAGE=$(top -bn2 -d 0.5 | grep "Cpu(s)" | tail -n1 | awk -F'[:, ]+' '{printf "%.0f", 100 - $8}')

ALERT_MESSAGE=""

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
	ALERT_MESSAGE+="Disk usage high: ${DISK_USAGE}% (Threshold: ${DISK_THRESHOLD}%). "
fi

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then 
    ALERT_MESSAGE+="CPU usage high: ${CPU_USAGE}% (Threshold: ${CPU_THRESHOLD}%). " 
fi

if [ -n "$ALERT_MESSAGE" ]; then 
	log_message "[ALERT] $HOSTNAME | $ALERT_MESSAGE"
else
	log_message "[OK] $HOSTNAME | Disk: ${DISK_USAGE}% | CPU: ${CPU_USAGE}%"
fi

