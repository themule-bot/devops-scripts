#!/bin/bash

# ================================
# portcheck.sh - Check if port is open
# Usage: ./portcheck.sh google.com 443
# ================================

HOST=$1
PORT=$2

if [ -z "$HOST" ] || [ -z "$PORT" ]; then
    echo "How to use: $0 <host> <port>"
    echo "Example:    $0 google.com 443"
    exit 1
fi

log () {
    echo "[$(date +%H:%M:%S)] $1"
}

log "Checking ${HOST}:${PORT}..."

if timeout 3 bash -c "echo >/dev/tcp/${HOST}/${PORT}" 2>/dev/null; then
    log "[v] ${HOST}:${PORT} is OPEN"
else
    log "[x] ${HOST}:${PORT} is CLOSED"
fi
