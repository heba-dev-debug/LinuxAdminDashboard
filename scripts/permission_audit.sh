\#!/bin/bash
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'
clear

echo -e "${BLUE}====================================${NC}"
echo "       PERMISSION AUDIT"
echo -e "${BLUE}====================================${NC}"

echo
echo "Files Inside Workspace:"
echo

ls -l workspace

echo
echo -e "${GREEN}====================================${NC}"
echo "EXECUTABLE FILES"
echo -e "${GREEN}====================================${NC}"

find workspace -type f -executable

echo
echo "===================================="
echo "WORLD WRITABLE FILES"
echo "===================================="

find workspace -type f -perm -002

echo
echo "===================================="
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Permission audit run. Risk: $risk" >> logs/dashboard.log
echo "===================================="
echo -e "${CYAN}RISK ASSESSMENT${NC}"
echo "===================================="

risk=$(find workspace/ -type f -perm -002 2>/dev/null | wc -l)
suid=$(find workspace/ -type f -perm -4000 2>/dev/null | wc -l)
total=$((risk + suid))

echo "World-writable files : $risk"
echo "SUID files found     : $suid"
echo ""

if [ $total -eq 0 ]; then
    echo -e "Risk Status: ${GREEN}SAFE - No issues found${NC}"
elif [ $total -le 3 ]; then
    echo -e "Risk Status: ${YELLOW}MODERATE - Review recommended${NC}"
else
    echo -e "Risk Status: ${RED}HIGH RISK - Action required!${NC}"
fi

echo "===================================="
echo "[$(date '+%Y-%m-%d %H:%M:%S')] [$(whoami)] Audit done. Risk score: $total" >> logs/dashboard.log
read -p "Press Enter to return..."
