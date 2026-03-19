#!/bin/bash
# Red Alert Monitor — macOS launcher
# הפעלה מהירה ללא התקנה

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Install dependencies if needed
pip3 install --quiet PyQt5 PyQtWebEngine requests 2>/dev/null || \
python3 -m pip install --quiet PyQt5 PyQtWebEngine requests 2>/dev/null

# Run the app, restart on crash
while true; do
    python3 "$SCRIPT_DIR/red_alert.py"
    EXIT_CODE=$?
    if [ $EXIT_CODE -eq 0 ]; then
        break
    fi
    sleep 2
done
