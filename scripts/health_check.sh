#!/bin/bash
# health_check.sh - Checks CPU, RAM, Disk usage, and service status

echo "=========================================="
echo "   SYSTEM HEALTH CHECK - $(date)"
echo "=========================================="

# 1. System Uptime & Load
echo -e "\n[1] System Uptime & Load:"
uptime

# 2. Memory (RAM) Usage
echo -e "\n[2] Memory Usage (MB):"
free -m

# 3. Disk Space Check (Alert if > 80%)
echo -e "\n[3] Disk Space Usage:"
df -h / | awk 'NR==1 || NR==2 {print}'

DISK_USAGE=$(df / | tail -1 | awk '{print $5}' | sed 's/%//')
if [ "$DISK_USAGE" -gt 80 ]; then
    echo "WARNING: Root disk usage is at ${DISK_USAGE}% (Above 80% threshold)!"
else
    echo "OK: Disk usage is healthy (${DISK_USAGE}%)."
fi

# 4. Critical Service Check (SSH example)
echo -e "\n[4] Service Status Check:"
if systemctl is-active --quiet ssh 2>/dev/null || service ssh status >/dev/null 2>&1; then
    echo "OK: SSH service is running."
else
    echo "INFO: SSH service is not active or not installed."
fi

echo -e "\n=========================================="