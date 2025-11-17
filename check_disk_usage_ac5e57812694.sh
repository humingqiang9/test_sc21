#!/bin/bash

# Script to check disk usage and alert if over 80%

# Get the disk usage percentage (removing the % symbol)
disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if disk usage is greater than 80%
if [ "$disk_usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${disk_usage}%!"
    echo "Please free up some disk space."
    # You could add additional alert mechanisms here, such as:
    # - Sending an email
    # - Writing to a log file
    # - Sending a notification
else
    echo "Disk usage is at ${disk_usage}%, which is acceptable."
fi

exit 0
