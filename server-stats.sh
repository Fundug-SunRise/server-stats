#!/bin/bash

echo "==============================================="
echo "         SERVER PERFORMANCE REPORT"
echo "==============================================="
echo "Generated: $(date)"
echo ""

echo "--------- GENERAL INFORMATION ---------"
echo "OS Version: $(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')"
echo "Uptime: $(uptime | awk -F'( |,|:)+' '{print $6,$7",",$8,"hours,",$9,"minutes."}')"
echo "Load Average: $(uptime | awk -F'load average:' '{print $2}')"
echo ""

echo "--------------- CPU -------------------"
cpu_idle=$(mpstat 1 1 | awk '/Average:/ {print 100 - $12}' | tail -1)
echo "Total CPU Usage: ${cpu_idle%.*}%"
echo ""

echo "--------------- MEMORY ----------------"
mem_info=$(free -m | awk 'NR==2{printf "Total: %sMB, Used: %sMB (%.2f%%), Free: %sMB (%.2f%%)", $2, $3, $3*100/$2, $4, $4*100/$2}')
echo "$mem_info"
echo ""

echo "---------------- DISK -----------------"
df -h / | awk 'NR==2{printf "Filesystem: %s\nTotal: %s, Used: %s (%s), Available: %s\n", $1, $2, $3, $5, $4}'
echo ""

echo "-------- TOP 5 PROCESSES BY CPU ------"
ps aux --sort=-%cpu | head -6 | awk 'NR>1{printf "User: %s, PID: %s, CPU Usage: %s%%, Command: %s\n", $1, $2, $3, $11}'
echo ""

echo "-------- TOP 5 PROCESSES BY MEMORY ----"
ps aux --sort=-%mem | head -6 | awk 'NR>1{printf "User: %s, PID: %s, Memory Usage: %s%%, Command: %s\n", $1, $2, $4, $11}'
echo ""