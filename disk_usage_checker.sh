#!/bin/bash

# Get disk usage percentage (removing the % symbol)
usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}% which is over 80%!"
    # You can customize this alert to send an email or log to a file
    # For example: echo "Disk usage alert: ${usage}%" >> /var/log/disk_usage.log
else
    echo "Disk usage is ${usage}%, which is under the 80% threshold."
fi