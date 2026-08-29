#!/bin/bash

# server-stats.sh
# Script to analyze basic server performance stats

echo "==============================================="
echo "           Server Performance Stats            "
echo "==============================================="
echo ""

# 1. Total CPU usage
echo "---------- CPU Usage ----------"
# Get the idle CPU percentage and calculate usage
CPU_IDLE=$(top -bn1 | grep "Cpu(s)" | sed "s/.*, *\([0-9.]*\)%* id.*/\1/")
if [ -z "$CPU_IDLE" ]; then
    CPU_IDLE=0
fi
# Using awk for floating point arithmetic
CPU_USAGE=$(awk "BEGIN {print 100 - $CPU_IDLE}")
echo "Total CPU Usage: ${CPU_USAGE}%"
echo ""

# 2. Total memory usage (Free vs Used including percentage)
echo "---------- Memory Usage ----------"
free -m | awk 'NR==2 {
    printf "Total: %s MB\n", $2
    printf "Used:  %s MB (%.2f%%)\n", $3, $3*100/$2
    printf "Free:  %s MB (%.2f%%)\n", $4, $4*100/$2
}'
echo ""

# 3. Total disk usage (Free vs Used including percentage)
echo "---------- Disk Usage ----------"
df -h --total -x tmpfs -x devtmpfs -x efivarfs -x squashfs | grep "total" | awk '{
    printf "Total: %s\n", $2
    printf "Used:  %s (%s)\n", $3, $5
    printf "Free:  %s\n", $4
}'
echo ""

# 4. Top 5 processes by CPU usage
echo "---------- Top 5 Processes by CPU Usage ----------"
ps -eo pid,user,cmd,%cpu,%mem --sort=-%cpu | head -n 6
echo ""

# 5. Top 5 processes by memory usage
echo "---------- Top 5 Processes by Memory Usage ----------"
ps -eo pid,user,cmd,%mem,%cpu --sort=-%mem | head -n 6
echo ""

echo "==============================================="
