#!/bin/bash
# system_info.sh - show basic system information and save a copy to logs/

STUDENT_NAME="FATHI 'IZZUDDIN BIN MOHAMAD AZHAR"

LOG_DIR="$HOME/linux_assignment/logs"
LOG_FILE="$LOG_DIR/system_log_$(date +%Y%m%d).log"

mkdir -p "$LOG_DIR"

# Everything inside { } goes to the screen and, through tee, to the log file
{
    echo "Welcome! This script was written by $STUDENT_NAME."
    echo
    echo "--- Date and time ---"
    date "+%A, %d %B %Y, %H:%M:%S"
    echo
    echo "--- Disk usage ---"
    df -h
    echo
    echo "--- Memory usage ---"
    free -h
    echo
    echo "--- Top five processes by CPU usage ---"
    ps -eo pid,user,%cpu,%mem,comm --sort=-%cpu | head -n 6   # header + 5 rows
} | tee "$LOG_FILE"

echo
echo "Output saved to $LOG_FILE"
