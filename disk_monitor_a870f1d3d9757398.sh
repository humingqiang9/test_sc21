#!/bin/bash

# Disk usage monitoring script
# Alerts if disk usage exceeds 80%

THRESHOLD=80

# Get disk usage percentage for root partition (remove % sign)
USAGE=$(df / | awk 'NR==2 {gsub(/%/,""); print $5}')

if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "WARNING: Disk usage is at ${USAGE}% (threshold: ${THRESHOLD}%)"
    exit 1
else
    echo "OK: Disk usage is at ${USAGE}%"
    exit 0
fi
