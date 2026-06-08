#!/bin/bash

clear

echo "===================================="
echo "       PERMISSION AUDIT"
echo "===================================="

echo
echo "Files Inside Workspace:"
echo

ls -l workspace

echo
echo "===================================="
echo "EXECUTABLE FILES"
echo "===================================="

find workspace -type f -executable

echo
echo "===================================="
echo "WORLD WRITABLE FILES"
echo "===================================="

find workspace -type f -perm -002

echo
echo "===================================="

read -p "Press Enter to return..."
