#!/bin/bash

# ================================
# backup.sh - Auto backup
# ================================

# konf
SOURCE="$HOME"
DEST="/tmp/backups"
DATE=$(date +%Y-%m-%d_%H-%M)
FILENAME="backup_${DATE}.tar.gz"
KEEP_DAYS="-mtime +7"

# func logging
log() {
    echo "[$(date +%H:%M:%S)] $1"
}

# create /tmp/backup if not there
if [ ! -d "$DEST" ]; then
    mkdir -p "$DEST"
    log " Backup directory created: $DEST"
fi

# run backup
log "Starting backup of $SOURCE"

tar -czf "${DEST}/${FILENAME}" \
    --exclude="$SOURCE/.cache" \
    --exclude="$SOURCE/.ssh" \
    "$SOURCE" 2>/dev/null

# check if successfully
if [ $? -eq 0 ]; then
    SIZE=$(du -sh "${DEST}/${FILENAME}" | cut -f1)
    log " [v] Backup done: ${FILENAME} (${SIZE})"
else
    log " [x] Backup failed!"
    exit 1
fi

# delete backups older than 7 days
log "Deleting old backups..."
find "$DEST" -name "backup_*.tar.gz" $KEEP_DAYS -delete

log "Done!"
