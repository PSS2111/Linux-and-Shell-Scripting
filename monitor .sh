#!/bin/bash

# =======================================================================
# PROJECT: Automated Server Health Monitor
# DESCRIPTION: Monitors disk space and uptime, logging results to a file.
# =======================================================================

# 1. GLOBAL VARIABLES
THRESHOLD=80
LOG_FILE="/tmp/server_health.log"

# 2. HEADER FUNCTION
# Prints a clean separator and the current timestamp to the log
print_header() {
    echo "==================================================" >> "$LOG_FILE"
    echo "  SERVER HEALTH REPORT - $(date '+%Y-%m-%d %H:%M:%S')" >> "$LOG_FILE"
    echo "==================================================" >> "$LOG_FILE"
}

# 3. DISK SPACE CHECK FUNCTION
# Extracts root disk usage and checks it against the threshold
check_disk_space() {
    echo "[Checking Disk Space...]" >> "$LOG_FILE"
    
    # Gets the usage percentage of '/' and strips the '%' sign
    disk_usage=$(df -h / | awk 'NR==2 {print $5}' | tr -d '%')
    
    echo "Current Root Disk Usage: ${disk_usage}%" >> "$LOG_FILE"
    
    # Conditional logic to verify if usage exceeds threshold
    if [ "$disk_usage" -gt "$THRESHOLD" ]; then
        echo "CRITICAL WARNING: Disk space is above ${THRESHOLD}%!" >> "$LOG_FILE"
    else
        echo "Status: Disk space usage is optimal." >> "$LOG_FILE"
    fi
    echo "" >> "$LOG_FILE"
}

# 4. SYSTEM UPTIME FUNCTION
# Records how long the system has been actively running
check_uptime() {
    echo "[Checking System Uptime...]" >> "$LOG_FILE"
    uptime_info=$(uptime -p)
    echo "System $uptime_info" >> "$LOG_FILE"
    echo "" >> "$LOG_FILE"
}

# =======================================================================
# MAIN EXECUTION
# =======================================================================

# Ensure the log file exists or create it
touch "$LOG_FILE"

# Execute functions sequentially
print_header
check_disk_space
check_uptime

echo "Execution complete. Report appended to $LOG_FILE"