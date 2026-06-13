#!/bin/bash
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;35m'
RESET='\033[1;0m'
clear

echo -e "${GREEN}=================================${NC}"
echo " ${GREEN}    SYSTEM INFORMATION${NC} "
echo "${GREEN}=================================${NC}"

echo
echo "Hostname:"
hostname

echo 
echo "Current User:"
whoami

echo
echo "Current Date:"
date

echo
echo "System Uptime:"
uptime

echo
echo "Disk Usage:"
df -h

echo 
echo "Kernal Information"
uname -a

echo 
echo "================================="

read -p  "Press Enter to return..."
