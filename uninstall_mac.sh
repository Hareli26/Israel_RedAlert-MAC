#!/bin/bash
# Red Alert Monitor — הסרת התקנה

INSTALL_DIR="$HOME/Applications/RedAlertIDF"
PLIST_PATH="$HOME/Library/LaunchAgents/com.redalert.monitor.plist"
DATA_DIR="$HOME/Library/Application Support/RedAlert"

echo "מסיר Red Alert Monitor..."

launchctl unload "$PLIST_PATH" 2>/dev/null || true
rm -f "$PLIST_PATH"
rm -rf "$INSTALL_DIR"
rm -f "$HOME/Desktop/הפעל RedAlert.command"

echo ""
echo "הוסר. נתוני הגדרות נשמרו ב: $DATA_DIR"
echo "(מחק ידנית אם רוצה: rm -rf \"$DATA_DIR\")"
