#!/bin/bash

echo "================================"
echo "       BACKUP AUTOMATION"
echo "================================"

SOURCE="/c/Users/Rehan Ansari/OneDrive/Desktop/Developer-Portfolio"
BACKUP="/c/Users/Rehan Ansari/OneDrive/Desktop/DeveloperPortfolio_Backup"

if [ -d "$SOURCE" ]; then
    mkdir -p "$BACKUP"
    if tar --exclude='.git' -czf "$BACKUP/Developer-Portfolio-backup.tar.gz" -C "$(dirname "$SOURCE")" "$(basename "$SOURCE")"; then
        echo "Backup completed successfully!"
        echo "Git metadata excluded."
        echo "Backup location: $BACKUP"
    else
        echo "Backup failed!"
    fi
else
    echo "Error: Source folder not found!"
fi
