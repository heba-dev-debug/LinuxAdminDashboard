#!/bin/bash

clear

echo "===================================="
echo "        BACKUP MANAGER"
echo "===================================="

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
