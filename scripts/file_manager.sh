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
            if [[ -z "$dirname" ]]; then
    echo -e "${RED}Error: name cannot be empty!${NC}"
    read -p "Press Enter..."; continue
fi
if [[ "$dirname" =~ [^a-zA-Z0-9._-] ]]; then
    echo -e "${RED}Error: use only letters, numbers, dot, dash!${NC}"
    read -p "Press Enter..."; continue
fi
            mkdir workspace/$dirname
if [ $? -ne 0 ]; then
    echo -e "${RED}Failed to create directory!${NC}"
else

    echo -e "${GREEN}Directory created successfully!${NC}"
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Created directory: $dirname" >> logs/dashboard.log
fi
            echo -e "${GREEN}Directory Created Successfully${NC}"
            read -p "Press Enter..."
            ;;

        2)
           if [[ -z "$filename" ]]; then
    echo -e "${RED}Error: name cannot be empty!${NC}"
    read -p "Press Enter..."; continue
fi
if [[ "$filename" =~ [^a-zA-Z0-9._-] ]]; then
    echo -e "${RED}Error: use only letters, numbers, dot, dash!${NC}"
    read -p "Press Enter..."; continue
fi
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
            if [[ -z "$filename" ]]; then
    echo -e "${RED}Error: name cannot be empty!${NC}"
    read -p "Press Enter..."; continue
fi
if [ ! -f "workspace/$filename" ]; then
    echo -e "${RED}Error: file does not exist!${NC}"
    read -p "Press Enter..."; continue
fi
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
