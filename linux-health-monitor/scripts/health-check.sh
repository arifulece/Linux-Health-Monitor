#!/bin/bash
REPORT="/root/linux-health-monitor/reports/health-report.txt"

echo "===================" > $REPORT
echo "Linux Server Health Report" >> $REPORT
echo "===================" >> $REPORT

echo "" >> $REPORT

echo "Server Hostname: " >> $REPORT
hostnamectl --static >> $REPORT

echo "" >> $REPORT

echo "Date:" >> $REPORT
date >> $REPORT

echo "" >> $REPORT

echo "Server Uptime:" >> $REPORT
uptime >> $REPORT

echo "" >> $REPORT

echo "CPU Load:" >> $REPORT
uptime | awk -F'load average:' '{print $2}' >> "$REPORT"

echo "" >> $REPORT

echo "Memory:" >> $REPORT
free -h >> $REPORT

echo "" >> $REPORT

echo "Disk:" >> $REPORT
df -h >> $REPORT

echo "" >> $REPORT

echo "Top CPU Processes:" >> $REPORT
ps aux --sort=-%cpu | head -6 >> $REPORT

echo "" >> $REPORT

echo "Server IP: " >> $REPORT
hostname -I >> $REPORT

echo "" >> $REPORT

echo "DNS Server: " >> $REPORT
cat /etc/resolv.conf >> $REPORT

echo "" >> $REPORT

echo "Finished Successfully"

echo "$(date) Health Check Completed" >> /root/linux-health-monitor/logs/health.log

