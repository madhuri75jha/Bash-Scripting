#!/bin/bash

export PATH="/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin"
DISK_THRESHOLD=80
CPU_THRESHOLD=75
LOG_FILE="/opt/monitoring/server_monitor_cron_enabled.log"
HOSTNAME=$(hostname)
SLACK_WEBHOOK_URL="YOUR_SLACK_WEBHOOK_URL"

log_message() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

send_slack_alert() {
	local MESSAGE="$1"
	local TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
	local PAYLOAD="{\"text\": \"*[SERVER ALERT]* on *${HOSTNAME}*\n*Time:* ${TIMESTAMP}\n*Details:* ${MESSAGE}\"}"
	local HTTP_STATUS=$(curl -s -o /dev/null -w "%{http_code}" -X POST -H 'Content-type: application/json' --data "$PAYLOAD" "$SLACK_WEBHOOK_URL")

if [ "$HTTP_STATUS" = "200" ]; then 
	log_message "[INFO] Slack alert delivered successfully." 
else
        log_message "[ERROR] Failed to send Slack alert (HTTP Status: $HTTP_STATUS)." 
fi
}

get_disk_usage() {
	df -h / | awk 'NR==2 {print $5}' | sed 's/%//'
}

get_cpu_usage() {
top -bn2 -d 0.5 | grep "Cpu(s)" | tail -n1 | awk -F'[:, ]+' '{printf "%.0f", 100 - $8}'
}

main() {
	local DISK_USAGE=$(get_disk_usage)
	local CPU_USAGE=$(get_cpu_usage)
	local ALERT_MESSAGE=""

if [ "$DISK_USAGE" -gt "$DISK_THRESHOLD" ]; then
	ALERT_MESSAGE+="Disk usage high: ${DISK_USAGE}% (Threshold: ${DISK_THRESHOLD}%). "
fi

if [ "$CPU_USAGE" -gt "$CPU_THRESHOLD" ]; then 
	ALERT_MESSAGE+="CPU usage high: ${CPU_USAGE}% (Threshold: ${CPU_THRESHOLD}%). " 
fi

if [ -n "$ALERT_MESSAGE" ]; then 
	log_message "[ALERT] $HOSTNAME | $ALERT_MESSAGE"
	send_slack_alert "$ALERT_MESSAGE"	
else
	log_message "[OK] $HOSTNAME | Disk: ${DISK_USAGE}% | CPU: ${CPU_USAGE}%"
fi
}
main
