#!/bin/bash

LOG_DIR="/var/log"
S3_BUCKET="pocketpills-log-archive"
RETENTION_DAYS=30
EMAIL="root"

FILES_FOUND=0
FILES_UPLOADED=0
FILES_DELETED=0
UPLOAD_FAILED=0

echo "========== Log Cleanup Started: $(date) =========="

# Find old logs
FILES=$(find $LOG_DIR -type f -name "*.log" -mtime +$RETENTION_DAYS 2>/dev/null)

for file in $FILES
do
    echo "Processing $file"
    ((FILES_FOUND++))

    aws s3 cp "$file" "s3://$S3_BUCKET/"

    if [ $? -eq 0 ]; then
        echo "Uploaded successfully: $file"
        ((FILES_UPLOADED++))

        rm "$file"
        ((FILES_DELETED++))

        echo "Deleted local file: $file"
    else
        echo "Upload failed: $file"
        ((UPLOAD_FAILED++))
    fi
done

REPORT="
Log Cleanup Report
-----------------------
Files Found: $FILES_FOUND
Uploaded: $FILES_UPLOADED
Deleted: $FILES_DELETED
Failed: $UPLOAD_FAILED
Time: $(date)
"

echo "$REPORT"

echo "$REPORT" | mail -s "Log Cleanup Report" $EMAIL

echo "========== Log Cleanup Finished =========="
