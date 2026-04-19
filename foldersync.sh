#!/bin/bash

set -o pipefail

# ---- Safe PATH for launchd ----
export PATH="/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

# ---- Paths ----
BASE_DIR="/Users/jaygurubalan/FolderSync"
LOG_FILE="$BASE_DIR/foldersync.log"
CONFIG_FILE="$BASE_DIR/foldersync.conf"

# ---- Start log ----
echo "=== SCRIPT INVOKED $(date) ===" >> "$LOG_FILE"

# Optional startup delay (remove if not needed)
sleep 10

# ---- Validate config ----
if [ ! -f "$CONFIG_FILE" ]; then
  echo "ERROR: Config file not found: $CONFIG_FILE" >> "$LOG_FILE"
  exit 1
fi

echo "---- Sync started at $(date) ----" >> "$LOG_FILE"

# ---- Sync loop ----
while IFS="|" read -r SRC DEST
do
  # trim whitespace
  SRC=$(echo "$SRC" | xargs)
  DEST=$(echo "$DEST" | xargs)

  # skip empty lines
  [ -z "$SRC" ] && continue
  [ -z "$DEST" ] && continue

  # check source exists
  if [ ! -d "$SRC" ]; then
    echo "WARNING: Missing source: $SRC" >> "$LOG_FILE"
    continue
  fi

  mkdir -p "$DEST"

  echo "Running rsync: $SRC -> $DEST" >> "$LOG_FILE"

  # run rsync with error capture
  if /usr/bin/rsync -av --update "$SRC"/ "$DEST"/ >> "$LOG_FILE" 2>&1; then
    echo "SUCCESS: $SRC -> $DEST" >> "$LOG_FILE"
  else
    echo "FAILED: $SRC -> $DEST" >> "$LOG_FILE"
  fi

done < "$CONFIG_FILE"

echo "---- Sync finished at $(date) ----" >> "$LOG_FILE"
