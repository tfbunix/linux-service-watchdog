#!/bin/bash

#a small program that watches a service on a Linux server using systemctl

SERVICE="${1:-nginx}"
LOG_FILE="watchdog.log"

log() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') - $1" | tee -a "$LOG_FILE"
}

if systemctl is-active --quiet "$SERVICE"; then
    log "$SERVICE is running. No action needed."
    exit 0
fi

log "$SERVICE is DOWN. Trying to restart it..."

if systemctl restart "$SERVICE"; then
    sleep 2
    if systemctl is-active --quiet "$SERVICE"; then
        log "$SERVICE restarted successfully."
        exit 0
    else
        log "ERROR: $SERVICE restarted but is not active again."
        exit 1
    fi
else
    log "ERROR: Failed to restart $SERVICE. Needs manual help."
    exit 1
fi
