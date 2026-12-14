#!/bin/bash

THRESHOLD=5.0 
LOG_FILE="/tmp/rogue_terminator.log"

ROGUE_PIDS=$(ps -eo pid,%mem,comm --sort=-%mem | awk -v limit="$THRESHOLD" 'NR>1 && $2 > limit && $3 == "python3" {print $1}')

if [ -z "$ROGUE_PIDS" ]; then
	echo "Status OK: No rogue processes detected."
else
	for PID in $ROGUE_PIDS; do
		echo "$(date '+%Y-%m-%d %H:%M:%S') - Terminating rogue process PID: $PID (Exceeded ${THRESHOLD}% MEM)" | tee -a "$LOG_FILE"
		kill -9 "$PID"
		done
fi

