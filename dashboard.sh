#!/bin/bash
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'
while true
do
     clear
echo -e "${BLUE}====================================${NC}"
echo -e "${GREEN} Smart Linux Admin Dashboard ${NC}"
echo "1. Show System Information"
echo "2. Users and Groups Information"
echo "3. File and Directory Manager"
echo "4. Permission Audit"
echo "5. Text / Log File Analyzer"
echo "6. Backup Manager"
echo "7. Generate Full Report"
echo "8. Exit"
echo -e "${BLUE}====================================${NC}"
read -p "Choose an option: " choice

if ! [[ "$choice" =~ ^[1-8]$ ]]; then
    echo "Invalid option."
    sleep 2
    continue
fi 
   case $choice in 
   
1) 
./scripts/system_info.sh
;;

2)
./scripts/users_groups.sh
;;

3)
    ./scripts/file_manager.sh

    ;;

4)
    ./scripts/permission_audit.sh
    ;;

5)
    ./scripts/text_analyzer.sh
    ;;

6)
    ./scripts/backup_manager.sh
    ;;

7)
    ./scripts/report_generator.sh
    ;;

8)
echo "Goodbye!"
exit
;;

*)
echo "Invalid Option"
;;

esac
echo 
read -p "Press Enter to continue..."

done

