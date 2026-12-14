#!/bin/bash

BACKUP_DIR="/tmp/backups"
LOG_FILE="/tmp/backup_utility.log"

log_message() {
	local MESSAGE="$1"
	echo "$(date '+%Y-%m-%d %H:%M:%S') - $MESSAGE" | tee -a "$LOG_FILE"
}

handle_error() {
	local ERROR_MSG="$1"
	log_message "ERROR: $ERROR_MSG"
	exit 1
}

create_backup() {
	local SOURCE_DIR="$1"
	local TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
	local ARCHIVE_NAME="back_up_${TIMESTAMP}.tar.gz"

	if [ ! -d "$SOURCE_DIR" ]; then
		handle_error "Source directory '$SOURCE_DIR' does not exist."
	fi

        mkdir -p "$BACKUP_DIR"
	log_message "Starting backup of $SOURCE_DIR..."

	tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" "$SOURCE_DIR" 2>/dev/null
	
	if [ $? -eq 0 ]; then
		log_message "SUCCESS!!!!!: Archive created at $BACKUP_DIR/$ARCHIVE_NAME"
	else
		handle_error "FAILED.... to archive $SOURCE_DIR."
	fi
}

# Main Execution
log_message "=== Backup Job Started ==="
create_backup "$1"
log_message "=== Backup Job Completed ==="
