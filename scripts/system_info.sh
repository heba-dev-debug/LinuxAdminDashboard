#!/bin/bash
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
CYAN='\033[1;36m'
NC='\033[0m'

while true; do
    clear
    echo "===================================="
    echo "       SYSTEM INFORMATION"
    echo "===================================="
    echo "1. Show All Info"
    echo "2. Return To Main Menu"
    echo "===================================="
    read -p "Choose: " choice

    if ! [[ "$choice" =~ ^[1-2]$ ]]; then
        echo -e "${RED}Invalid option!${NC}"
        read -p "Press Enter..."; continue
    fi

    case $choice in
        1)
            echo ""
            echo "Current Date:"; date
            echo ""
            echo "System Uptime:"; uptime
            echo ""
            echo "Disk Usage:"; df -h
            echo ""
            echo "Kernel Information:"; uname -a
            echo ""
            echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Viewed system info" >> logs/dashboard.log
            read -p "Press Enter..."
            ;;
        2)
            break
            ;;
    esac
done
