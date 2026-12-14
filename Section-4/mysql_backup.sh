#!/bin/bash
set -o pipefail

PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

DB_NAME="shop_db" 
DB_USER="backup_user" 
DB_PASS="SecurePass2026"
BACKUP_DIR="/home/ubuntu/db_backups"
TIMESTAMP=$(date '+%Y%m%d_%H%M%S')
BACKUP_FILE="$BACKUP_DIR/${DB_NAME}_${TIMESTAMP}.sql.gz"

mkdir -p "$BACKUP_DIR"

echo "$(date '+%Y-%m-%d %H:%M:%S') - Starting backup for $DB_NAME..."

mysqldump -u "$DB_USER" -p"$DB_PASS" "$DB_NAME" | gzip > "$BACKUP_FILE"

if [ $? -eq 0 ]; then
	echo "SUCCESS: Backup saved to $BACKUP_FILE"
else
	echo "ERROR: Database backup failed!"
	exit 1
fi


echo "Cleaning up backups older than  7 days.."
find "$BACKUP_DIR" -type f -name "*.sql.gz" -mtime +7 -delete
echo "Backup and rotation complete!"
