#!/bin/bash
set -e

LIVE_DIRECTORY="$HOME/Projects/GuildedGame/"
BACKUP_DIRECTORY="/mnt/TylerFS/GuildGame/"
BAK_DIRECTORY="${BACKUP_DIRECTORY%/}.bak/"
SNAPSHOT_PARENT_DIRECTORY="/mnt/TylerFS/GuildGameBackups/"
SNAPSHOT_NAME="GameBackup-$(date +%Y-%m-%d)"
SNAPSHOT_DIRECTORY="${SNAPSHOT_PARENT_DIRECTORY}${SNAPSHOT_NAME}"
INCOMPLETE_DIRECTORY="${SNAPSHOT_DIRECTORY}.incomplete"

echo "1. Copying current backup into .bak..."
mkdir -p "$BACKUP_DIRECTORY"
rsync -a --delete --info=progress2 "$BACKUP_DIRECTORY" "$BAK_DIRECTORY"

echo "2. Copying live directory into backup..."
rsync -a --delete --info=progress2 "$LIVE_DIRECTORY" "$BACKUP_DIRECTORY"

mkdir -p "$SNAPSHOT_PARENT_DIRECTORY"
if [ -d "$SNAPSHOT_DIRECTORY" ]; then
    echo "3. Updating ${SNAPSHOT_NAME}..."
    rsync -a --delete --info=progress2 "$LIVE_DIRECTORY" "$SNAPSHOT_DIRECTORY/"
else
    echo "3. Creating ${SNAPSHOT_NAME}..."
    rsync -a --delete --info=progress2 "$LIVE_DIRECTORY" "$INCOMPLETE_DIRECTORY/"
    mv "$INCOMPLETE_DIRECTORY" "$SNAPSHOT_DIRECTORY"
fi

echo "Backup complete."
