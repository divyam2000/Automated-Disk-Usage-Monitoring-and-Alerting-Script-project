#!/bin/bash
# ==========================================================
# Script Name : disk_monitor.sh
# Author      : M Divya
# Description : Automated Disk Usage Monitoring and Alerting Script
# Version     : 1.0
# Date        : 26-Oct-2025
# ==========================================================

# ---------- Configuration Section ----------
THRESHOLD=80                        # Default threshold percentage for alerts
LOG_FILE="/var/log/disk_monitor.log" # Log file location
EMAIL="admin@example.com"            # Optional email address for alerts (set empty "" to disable email)

# ---------- Function: Write log entries ----------
log_message() {
    local TYPE=$1
    local MESSAGE=$2
    local TIMESTAMP
    TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
    echo "[$TIMESTAMP] $TYPE: $MESSAGE" | tee -a "$LOG_FILE"
}

# ---------- Function: Send email alert ----------
send_email() {
    local PARTITION=$1
    local USAGE=$2

    if [[ -n "$EMAIL" ]]; then
        SUBJECT="⚠️ Disk Usage Alert: $PARTITION at ${USAGE}%"
        BODY="Warning: The disk partition $PARTITION has reached $USAGE% usage, exceeding the threshold of $THRESHOLD%."
        echo "$BODY" | mail -s "$SUBJECT" "$EMAIL"
        log_message "INFO" "Email alert sent to $EMAIL for $PARTITION usage at ${USAGE}%."
    fi
}

# ---------- Function: Check disk usage ----------
check_disk_usage() {
    df -hP | grep '^/dev/' | while read -r line; do
        PARTITION=$(echo "$line" | awk '{print $1}')
        USAGE=$(echo "$line" | awk '{print $5}' | sed 's/%//')
        MOUNT_POINT=$(echo "$line" | awk '{print $6}')

        if (( USAGE >= THRESHOLD )); then
            log_message "WARNING" "$PARTITION ($MOUNT_POINT) usage at ${USAGE}% exceeds threshold ($THRESHOLD%)."
            send_email "$PARTITION" "$USAGE"
        else
            log_message "INFO" "$PARTITION ($MOUNT_POINT) usage at ${USAGE}% is within safe limit."
        fi
    done
}

# ---------- Main Execution ----------
log_message "INFO" "Starting disk usage check..."
check_disk_usage
log_message "INFO" "Disk usage check completed."
