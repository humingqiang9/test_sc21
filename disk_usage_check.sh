#!/bin/bash

# Script to check disk usage and alert if over 80%

# Get the disk usage percentage (removing the % sign)
disk_usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if disk usage is over 80%
if [ "$disk_usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${disk_usage}% which is over 80%!"
    # You can add additional alert mechanisms here (email, logging, etc.)
else
    echo "Disk usage is ${disk_usage}%, which is under the 80% threshold."
fi

# Display detailed disk usage information
echo "Detailed disk usage:"
df -h /