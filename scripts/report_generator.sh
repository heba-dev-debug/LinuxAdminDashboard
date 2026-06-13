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
if [ ! -d "reports" ]; then
    mkdir reports
    echo -e "${YELLOW}Created reports directory.${NC}"
fi
if [ $? -ne 0 ]; then
    echo -e "${RED}Report generation failed!${NC}"
else
    echo -e "${GREEN}Report generated successfully!${NC}"
fi
echo "Report Generated Successfully!"
echo
echo "Report Location:"
echo "$report_file"

echo
csv_file="reports/system_report.csv"
echo "Field,Value" > $csv_file
echo "Date,$(date '+%Y-%m-%d %H:%M:%S')" >> $csv_file
echo "User,$(whoami)" >> $csv_file
echo "Hostname,$(hostname)" >> $csv_file
echo "Kernel,$(uname -r)" >> $csv_file
echo "Disk Used,$(df -h / | awk 'NR==2{print $5}')" >> $csv_file
echo "Memory Used,$(free -h | awk '/Mem:/{print $3}')" >> $csv_file
echo "Memory Total,$(free -h | awk '/Mem:/{print $2}')" >> $csv_file

echo ""
echo -e "${GREEN}CSV report saved: $csv_file${NC}"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] CSV report generated" >> logs/dashboard.log
html_file="reports/system_report.html"
cat > $html_file << EOF
<!DOCTYPE html>
<html>
<head>
<title>Linux Admin Report</title>
<style>
  body { font-family: Arial; background: #1e1e2e; color: #cdd6f4; padding: 30px; }
  h1   { color: #89b4fa; }
  p    { color: #a6adc8; }
  table { border-collapse: collapse; width: 55%; margin-top: 20px; }
  th, td { border: 1px solid #45475a; padding: 10px 18px; text-align: left; }
  th   { background: #313244; color: #cba6f7; }
  tr:nth-child(even) { background: #181825; }
  tr:hover { background: #313244; }
</style>
</head>
<body>
<h1>Smart Linux Admin Dashboard Report</h1>
<p>Generated: $(date)</p>
<table>
  <tr><th>Field</th><th>Value</th></tr>
  <tr><td>Current User</td><td>$(whoami)</td></tr>
  <tr><td>Hostname</td><td>$(hostname)</td></tr>
  <tr><td>Kernel</td><td>$(uname -r)</td></tr>
  <tr><td>Disk Used</td><td>$(df -h / | awk 'NR==2{print $5}')</td></tr>
  <tr><td>Memory Used</td><td>$(free -h | awk '/Mem:/{print $3}')</td></tr>
  <tr><td>Memory Total</td><td>$(free -h | awk '/Mem:/{print $2}')</td></tr>
  <tr><td>Uptime</td><td>$(uptime -p)</td></tr>
</table>
</body>
</html>
EOF

echo -e "${GREEN}HTML report saved: $html_file${NC}"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] HTML report generated" >> logs/dashboard.log
read -p "Press Enter to return..."
