#!/bin/bash
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;35m'
RESET='\033[0m'
clear

report_file="reports/system_report.txt"

echo -e "${YELLOW}====================================${NC}" > $report_file
echo -e "${YELLOW}SMART LINUX ADMIN DASHBOARD REPORT${NC}" >> $report_file
echo -e "${YELLOW}====================================${NC}" >> $report_file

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
