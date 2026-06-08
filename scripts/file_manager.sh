#!/bin/bash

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
            echo "Directory Created Successfully"
            read -p "Press Enter..."
            ;;

        2)
            read -p "File Name: " filename
            touch workspace/$filename
            echo "File Created Successfully"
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
            echo "File Deleted Successfully"
            read -p "Press Enter..."
            ;;

        5)
            break
            ;;

        *)
            echo "Invalid Option"
            read -p "Press Enter..."
            ;;

    esac

done
