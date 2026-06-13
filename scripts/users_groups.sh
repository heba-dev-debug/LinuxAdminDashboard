#!/bin/bash

clear

echo "===================================="
echo "    USERS & GROUPS INFORMATION"
echo "===================================="

echo
echo "Current User:"
whoami

echo
echo "User ID Information:"
id

echo
echo "Current User Groups:"
groups

echo
echo "===================================="
echo "SYSTEM USERS"
echo "===================================="

cut -d: -f1 /etc/passwd

echo
echo "===================================="
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Viewed users and groups" >> logs/dashboard.log
read -p "Press Enter to return..."

