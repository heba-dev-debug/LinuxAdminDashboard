#!/bin/bash
RED='\033[1;31m'
YELLOW='\033[1;33m'
GREEN='\033[0;32m'
BLUE='\033[1;34m'
CYAN='\033[1;35m'
RESET='\033[0m'
clear

echo -e "${CYAN}====================================${NC}"
echo -e "   ${CYAN}     BACKUP MANAGER{NC}"
echo -e "${CYAN}====================================${NC}"

backup_name="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"

tar -czf backups/$backup_name workspace

echo
echo "Backup Created Successfully!"
echo
echo "Backup File:"
echo "$backup_name"

echo
echo "Available Backups:"
ls backups

echo
read -p "Press Enter to return..."
