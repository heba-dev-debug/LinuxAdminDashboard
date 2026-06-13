#!/bin/bash

while true
do
    clear

    echo "===================================="
    echo "        TEXT ANALYZER"
    echo "===================================="
echo "1. Count Lines"
echo "2. Search Keyword in sample.txt"
echo "3. Show Unique Lines"
echo "4. Sort File"
echo "5. Search in ALL files"
echo "6. Return To Main Menu"   
 echo "===================================="

    if ! [[ "$choice" =~ ^[1-5]$ ]]; then
    echo -e "${RED}Invalid option. Choose 1-5.${NC}"
    read -p "Press Enter..."; continue
fi

    case $choice in

        1)
            wc -l workspace/sample.txt
            read -p "Press Enter..."
            ;;

        2)
            if [[ -z "$keyword" ]]; then
    echo -e "${RED}Error: keyword cannot be empty!${NC}"
    read -p "Press Enter..."; continue
fi
            grep "$keyword" workspace/sample.txt
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Searched for keyword: $keyword" >> logs/dashboard.log
            read -p "Press Enter..."
            ;;

        3)
            sort workspace/sample.txt | uniq
            read -p "Press Enter..."
            ;;

        4)
            sort workspace/sample.txt
            read -p "Press Enter..."
            ;;

     5)
    read -p "Enter keyword to search: " keyword
    if [[ -z "$keyword" ]]; then
        echo -e "${RED}Error: keyword cannot be empty!${NC}"
        read -p "Press Enter..."; continue
    fi
    echo ""
    echo -e "${CYAN}Searching all files in workspace/ for: $keyword${NC}"
    echo "===================================="
    grep -r "$keyword" workspace/ --include="*.txt" -n
    if [ $? -ne 0 ]; then
        echo -e "${YELLOW}No matches found.${NC}"
    fi
    echo "===================================="
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Multi-file search for: $keyword" >> logs/dashboard.log
    read -p "Press Enter..."
    ;;

6)
    break
    ;;
        *)
            echo "Invalid Option"
            read -p "Press Enter..."
            ;;

    esac

done
