#!/bin/bash
# daily_backup.sh - Compresses critical files into a dated backup archive

SOURCE_DIR="$HOME/important_docs"
BACKUP_DIR="$HOME/backups"
LOG_FILE="$BACKUP_DIR/backup.log"
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
ARCHIVE_NAME="backup_${TIMESTAMP}.tar.gz"

# Create sample source and backup directories if they do not exist
mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"
if [ -z "$(ls -A "$SOURCE_DIR")" ]; then
    echo "Sample operational config file - created on $(date)" > "$SOURCE_DIR/sample_config.txt"
fi

echo "Starting backup of $SOURCE_DIR..."

# Create compressed backup archive
if tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" -C "$SOURCE_DIR" . 2>/dev/null; then
    echo "[$(date)] SUCCESS: Created $BACKUP_DIR/$ARCHIVE_NAME" | tee -a "$LOG_FILE"
else
    echo "[$(date)] ERROR: Backup failed for $SOURCE_DIR" | tee -a "$LOG_FILE"
    exit 1
fi