#!/bin/bash

# Author: Sadhna Godara
# Roll No: 2601840007

echo "=================================="
echo "Developer System Report"
echo "Name : Sadhna Godara"
echo "Roll No : 2601840007"
echo "Date : $(date)"
echo "=================================="

CPU=$(lscpu | grep "Model name" | cut -d ":" -f2)
CORES=$(nproc)

echo ""
echo "CPU Model : $CPU"
echo "CPU Cores : $CORES"

echo ""
echo "Memory Information"

free -h | awk '/Mem:/ {print "Used Memory  : " $3 "\nTotal Memory : " $2}'

echo ""
echo "Top 3 CPU Processes"

ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo ""
echo "Report generated successfully."
