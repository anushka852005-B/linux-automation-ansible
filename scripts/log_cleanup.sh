#!/bin/bash

echo "Starting log cleanup - $(date)"

# Logs older than 7 days delete karo
find /var/log -name "*.log" -mtime +7 -exec rm -f {} \;
echo "Old logs cleaned!"

# Disk usage after cleanup
echo "Disk usage after cleanup:"
df -h

echo "Log cleanup complete - $(date)"
