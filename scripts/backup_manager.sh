#!/bin/bash
RED='\033[1;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[1;35m'
NC='\033[0m'

while true; do
    clear
    echo -e "${CYAN}====================================${NC}"
    echo -e "${CYAN}         BACKUP MANAGER            ${NC}"
    echo -e "${CYAN}====================================${NC}"
    echo "1. Create Backup"
    echo "2. Restore Backup"
    echo "3. List All Backups"
    echo "4. Return To Main Menu"
    echo -e "${CYAN}====================================${NC}"
    read -p "Choose: " choice

    if ! [[ "$choice" =~ ^[1-4]$ ]]; then
        echo -e "${RED}Invalid option! Choose 1-4.${NC}"
        read -p "Press Enter..."; continue
    fi

    case $choice in

        1)
            clear
            echo -e "${CYAN}====================================${NC}"
            echo -e "${CYAN}         CREATE BACKUP             ${NC}"
            echo -e "${CYAN}====================================${NC}"
            backup_name="backup_$(date +%Y-%m-%d_%H-%M-%S).tar.gz"
            tar -czf backups/$backup_name workspace
            if [ $? -ne 0 ]; then
                echo -e "${RED}Backup failed!${NC}"
                echo "[         $(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] ERROR: Backup failed" >> logs/dashboard.log
            else
                echo -e "${GREEN}Backup created successfully!${NC}"
                echo ""
                echo " Backup file: $backup_name"
                echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Backup created: $backup_name" >> logs/dashboard.log
            fi
            read -p "Press Enter..."
            ;;

        2)
            clear
            echo -e "${CYAN}====================================${NC}"
            echo -e "${CYAN}         RESTORE BACKUP            ${NC}"
            echo -e "${CYAN}====================================${NC}"
            echo ""
            echo -e "${YELLOW}Available backups:${NC}"
            ls backups/
            echo ""
            read -p "Enter backup filename to restore: " bfile
            if [[ -z   "$bfile" ]]; then
                echo -e "${RED}Error: filename cannot be empty!${NC}"
                read -p "Press Enter..."; continue
            fi
            if [ ! -f "backups/$bfile" ]; then
                echo -e "${RED}Error: file not found in backups/${NC}"
                read -p "Press Enter..."; continue
            fi
            tar -xzf backups/$bfile
            if [ $? -ne 0 ]; then
                echo -e "${RED}Restore failed!${NC}"
                echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] ERROR: Restore failed: $bfile" >> logs/dashboard.log
            else
                echo -e "${GREEN}Restored successfully!${NC}"
                echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Restored backup: $bfile" >> logs/dashboard.log
            fi
            read -p "Press Enter..."
            ;;

        3)
            clear
            echo -e "${CYAN}====================================${NC}"
            echo -e "${CYAN}         ALL BACKUPS               ${NC}"
            echo -e "${CYAN}====================================${NC}"
            echo "" 
            ls -lh backups/
            echo ""
            read -p "Press Enter..."
            ;;

        4)
            break
            ;;

    esac
done
Save and exit:           
