#!/bin/bash

# Configuration
OVERLAY_PATH="/home/draken/shell/quickshell/music-overlay.qml"
IMPORT_PATH="/home/draken/shell"
QS_BIN="/usr/bin/qs"

# Check if the overlay is already running
if pgrep -f "$OVERLAY_PATH" > /dev/null; then
    # If running, kill it
    pkill -f "$OVERLAY_PATH"
else
    # If not running, start it
    QML_IMPORT_PATH="$IMPORT_PATH" "$QS_BIN" -p "$OVERLAY_PATH" &
fi
