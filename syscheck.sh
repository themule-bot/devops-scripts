#!/bin/bash

# ================================
# syscheck.sh - System health check
# ================================

# func logging
log() {
    echo "[$(date +%H:%M:%S)] $1"
}

echo "========================================="
echo "System Health Check - $(date +%Y:%m:%d_%H:%M:%S)"
echo "========================================="

# CPU
cpu=$(top -bn1 | grep "Cpu(s)" | awk '{print $2}')
log "Cpu-usage: ${cpu}%"

# RAM
total=$(free -m | grep Mem | awk '{print $2}')
used=$(free -m | grep Mem | awk '{print $3}')
free_mem=$(free -m | grep Mem | awk '{print $4}')
log "RAM: ${used}MB used of ${total}MB - ${free_mem}MB free"

# DISK
disk=$(df / | tail -1 | awk '{print $5}')
log "Disk: ${disk} used"

# Check if DISK is almost full
disk_num=$(echo ${disk} | tr -d '%')
if [ $disk_num -gt 80 ]; then
    log "[x] Varning: Disk usage over 80%"
else
    log "[v] Disk OK"
fi

# Active network connections
connections_tcp=$( ss -tn | grep "ESTAB" | wc -l )
connections_upd=$( ss -tu | grep "ESTAB" | wc -l)
log "Active TCP-connections: ${connections_tcp}"
log "Active UPD-connections: ${connections_upd}"

# Check if Nginx online
if systemctl is-active nginx --quiet; then
    log "[v] Nginx running"
else
    log "[x] Nginx dead"
fi

echo "================================"

    