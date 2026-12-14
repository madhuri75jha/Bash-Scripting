#!/bin/bash
TODAY=$(date +%F)
mkdir -p log_archive
mv app.log log_archive/app_$TODAY.log
mv db.log log_archive/db_$TODAY.log
echo "Logs successfully archived for $TODAY!"

