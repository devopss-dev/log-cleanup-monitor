#!/bin/bash

LOG_DIR="./logs"
DAYS=7
THRESHOLD=80

echo "Starting log cleanup..."

# delete old logs
find $LOG_DIR -type f -name "*.log" -mtime +$DAYS -delete

# check disk usage
USAGE=$(df -h . | awk 'NR==2 {print $5}' | sed 's/%//')

if [ $USAGE -gt $THRESHOLD ]; then
  echo "Warning: Disk usage is ${USAGE}%"
else
  echo "Disk usage OK: ${USAGE}%"
fi

echo "Done!"
