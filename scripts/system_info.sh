#!/bin/bash
clear

echo "================================="
echo "      SYSTEM INFORMATION "
echo "================================="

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
