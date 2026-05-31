# System Information Script
# Author: Rory Anderson
# Created: May 31 2026
# Purpose: Quick system health check
#!/bin/bash

echo "================================="
echo "   System REPORT - $(date)"
echo "================================="

echo ""
echo "--- DISK SPACE ---"
df -h

echo ""
echo "--- MEMORY USAGE ---"
free -h

echo ""
echo "--- WHO IS LOGGED IN ---"
whoami
hostname

echo""
echo "--- TOP 5 RUNNING PROCESSES ---"
ps aux --sort=-%cpu | head -6
echo ""
echo "--- NETWORK INFO ---"
ip addr show | grep "inet "

echo ""
echo "================================="
echo " END OF REPORT"
echo "================================="
