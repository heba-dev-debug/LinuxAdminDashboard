#!/bin/bash

clear

report_file="reports/system_report.txt"

echo "====================================" > $report_file
echo "SMART LINUX ADMIN DASHBOARD REPORT" >> $report_file
echo "====================================" >> $report_file

echo "" >> $report_file

echo "Generated Date:" >> $report_file
date >> $report_file

echo "" >> $report_file

echo "Current User:" >> $report_file
whoami >> $report_file

echo "" >> $report_file

echo "Hostname:" >> $report_file
hostname >> $report_file

echo "" >> $report_file

echo "Kernel Information:" >> $report_file
uname -a >> $report_file

echo "" >> $report_file

echo "Disk Usage:" >> $report_file
df -h >> $report_file

echo "" >> $report_file

echo "Memory Usage:" >> $report_file
free -h >> $report_file

echo
echo "Report Generated Successfully!"
echo
echo "Report Location:"
echo "$report_file"

echo
read -p "Press Enter to return..."
