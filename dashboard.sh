#!/bin/bash

while true
do
     clear
echo "======================================"
echo " Smart Linux Admin Dashboard"
echo "1. Show System Information"
echo "2. Users and Groups Information"
echo "3. File and Directory Manager"
echo "4. Permission Audit"
echo "5. Text / Log File Analyzer"
echo "6. Backup Manager"
echo "7. Generate Full Report"
echo "8. Exit"
echo "======================================"

   read -p "Choose an option: " choice
   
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

