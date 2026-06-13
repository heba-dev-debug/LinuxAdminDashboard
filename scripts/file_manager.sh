#!/bin/bash
RED='\033[1;31m'
GREEN='\033[1;32m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
CYAN='\033[1;35m'
RESET=='\033[0m'

while true
do
    clear

    echo "===================================="
    echo "         FILE MANAGER"
    echo "===================================="
    echo "1. Create Directory"
    echo "2. Create File"
    echo "3. List Files"
    echo "4. Delete File"
    echo "5. Return To Main Menu"
    echo "===================================="

    read -p "Choose: " choice

    case $choice in

        1)
            read -p "Directory Name: " dirname
            mkdir workspace/$dirname
            echo -e "${GREEN}Directory Created Successfully${NC}"
            read -p "Press Enter..."
            ;;

        2)
            read -p "File Name: " filename
            touch workspace/$filename
            echo -e "${YELLOW}File Created Successfully${YELLOW}"
            read -p "Press Enter..."
            ;;

        3)
            echo
            ls -l workspace
            echo
            read -p "Press Enter..."
            ;;

        4)
            read -p "File Name To Delete: " filename
            rm -f workspace/$filename
            echo -e "${GREEN}File Deleted Successfully${NC}"
            read -p "Press Enter..."
            ;;

        5)
            break
            ;;

        *)
            echo -e "${RED}Invalid Option${NC}"
            read -p "Press Enter..."
            ;;

    esac

done
