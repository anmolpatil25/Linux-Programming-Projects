#!/bin/bash
# log_analyzer.sh - Original system report generator
# Author: Your Name
# Date: 2025-11-09

REPORT_DIR="$HOME/reports"
mkdir -p "$REPORT_DIR"

REPORT_FILE="$REPORT_DIR/system-report-$(date +%F).txt"

echo "============================" > "$REPORT_FILE"
echo "System Report - $(date)" >> "$REPORT_FILE"
echo "============================" >> "$REPORT_FILE"

echo -e "\nCPU Usage:" >> "$REPORT_FILE"
top -bn1 | grep "Cpu(s)" >> "$REPORT_FILE"

echo -e "\nMemory Usage:" >> "$REPORT_FILE"
free -h >> "$REPORT_FILE"

echo -e "\nDisk Usage:" >> "$REPORT_FILE"
df -h >> "$REPORT_FILE"

echo -e "\nTop 5 Processes (by CPU):" >> "$REPORT_FILE"
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6 >> "$REPORT_FILE"

echo -e "\nRecent System Logs (last 50 lines):" >> "$REPORT_FILE"
if [ -f /var/log/syslog ]; then
    tail -n 50 /var/log/syslog >> "$REPORT_FILE"
else
    echo "Syslog not found (use /var/log/messages on some distros)" >> "$REPORT_FILE"
fi

echo -e "\nReport saved to $REPORT_FILE"
