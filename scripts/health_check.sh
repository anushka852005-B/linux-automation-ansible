#!/bin/bash

echo "=============================="
echo "  SYSTEM HEALTH CHECK REPORT  "
echo "=============================="
echo "Date: $(date)"
echo ""

echo "--- CPU Usage ---"
top -bn1 | grep "Cpu(s)" | awk '{print $2}' | cut -d'%' -f1

echo ""
echo "--- Memory Usage ---"
free -h

echo ""
echo "--- Disk Usage ---"
df -h

echo ""
echo "--- Running Services ---"
systemctl list-units --type=service --state=running --no-pager

echo ""
echo "--- Last 5 System Logs ---"
journalctl -n 5 --no-pager

echo ""
echo "=============================="
echo "     HEALTH CHECK COMPLETE    "
echo "=============================="
