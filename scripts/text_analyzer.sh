#!/bin/bash

while true
do
    clear

    echo "===================================="
    echo "        TEXT ANALYZER"
    echo "===================================="
    echo "1. Count Lines"
    echo "2. Search Keyword"
    echo "3. Show Unique Lines"
    echo "4. Sort File"
    echo "5. Return To Main Menu"
    echo "===================================="

    read -p "Choose: " choice

    case $choice in

        1)
            wc -l workspace/sample.txt
            read -p "Press Enter..."
            ;;

        2)
            read -p "Keyword: " keyword
            grep "$keyword" workspace/sample.txt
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
            break
            ;;

        *)
            echo "Invalid Option"
            read -p "Press Enter..."
            ;;

    esac

done
