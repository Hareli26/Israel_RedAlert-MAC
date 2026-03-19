#!/bin/bash
# ================================================================
#  Red Alert Monitor — install_mac.sh
#  מתקין את התוכנה ל-~/Applications/RedAlertIDF
#  ומגדיר הפעלה אוטומטית עם macOS (LaunchAgent)
# ================================================================

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
INSTALL_DIR="$HOME/Applications/RedAlertIDF"
PLIST_DIR="$HOME/Library/LaunchAgents"
PLIST_PATH="$PLIST_DIR/com.redalert.monitor.plist"
LABEL="com.redalert.monitor"

echo ""
echo "  ============================================="
echo "   Red Alert Monitor — התקנה ל-macOS"
echo "   יעד: $INSTALL_DIR"
echo "  ============================================="
echo ""

# ── בדוק Python ──────────────────────────────────────────────
PYTHON_CMD=""
if command -v python3 &>/dev/null; then
    PYTHON_CMD="python3"
elif command -v python &>/dev/null; then
    PYTHON_CMD="python"
else
    echo "[!] Python לא נמצא. התקן Python 3.9+ מ-https://www.python.org"
    exit 1
fi
echo "[✓] Python נמצא: $PYTHON_CMD ($($PYTHON_CMD --version))"

# ── התקן תלויות ──────────────────────────────────────────────
echo "[1/4] מתקין תלויות Python..."
$PYTHON_CMD -m pip install --quiet --upgrade PyQt5 PyQtWebEngine requests

# ── צור תיקיית התקנה ─────────────────────────────────────────
echo "[2/4] מעתיק קבצים ל-$INSTALL_DIR..."
mkdir -p "$INSTALL_DIR"
cp "$SCRIPT_DIR/red_alert.py" "$INSTALL_DIR/red_alert.py"
cp "$SCRIPT_DIR/requirements.txt" "$INSTALL_DIR/requirements.txt" 2>/dev/null || true
cp "$SCRIPT_DIR/run_mac.sh" "$INSTALL_DIR/run_mac.sh" 2>/dev/null || true
chmod +x "$INSTALL_DIR/run_mac.sh"

# ── LaunchAgent ───────────────────────────────────────────────
echo "[3/4] מגדיר LaunchAgent (הפעלה עם macOS)..."
mkdir -p "$PLIST_DIR"

# עצור LaunchAgent קיים
launchctl unload "$PLIST_PATH" 2>/dev/null || true

PYTHON_PATH="$(which $PYTHON_CMD)"

cat > "$PLIST_PATH" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN"
  "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>Label</key>
    <string>$LABEL</string>
    <key>ProgramArguments</key>
    <array>
        <string>$PYTHON_PATH</string>
        <string>$INSTALL_DIR/red_alert.py</string>
    </array>
    <key>RunAtLoad</key>
    <true/>
    <key>KeepAlive</key>
    <false/>
    <key>StandardOutPath</key>
    <string>$HOME/Library/Logs/RedAlert/stdout.log</string>
    <key>StandardErrorPath</key>
    <string>$HOME/Library/Logs/RedAlert/stderr.log</string>
</dict>
</plist>
EOF

mkdir -p "$HOME/Library/Logs/RedAlert"
launchctl load "$PLIST_PATH"
echo "  [✓] LaunchAgent הוגדר בהצלחה"

# ── יצור קיצור דרך ───────────────────────────────────────────
echo "[4/4] יוצר קיצור דרך ב-Desktop..."
DESKTOP="$HOME/Desktop"
if [ -d "$DESKTOP" ]; then
    cat > "$DESKTOP/הפעל RedAlert.command" <<EOF2
#!/bin/bash
cd "$INSTALL_DIR"
$PYTHON_CMD "$INSTALL_DIR/red_alert.py"
EOF2
    chmod +x "$DESKTOP/הפעל RedAlert.command"
    echo "  [✓] קיצור דרך נוצר ב-Desktop"
fi

echo ""
echo "  ============================================="
echo "   ✅  ההתקנה הושלמה!"
echo ""
echo "   נתיב:   $INSTALL_DIR/red_alert.py"
echo "   LaunchAgent: $PLIST_PATH"
echo ""
echo "   להפעלה עכשיו:"
echo "   $PYTHON_CMD $INSTALL_DIR/red_alert.py"
echo "  ============================================="
echo ""

read -p "הפעל עכשיו? (y/n): " LAUNCH
if [[ "$LAUNCH" =~ ^[Yy]$ ]]; then
    open -a Terminal "$INSTALL_DIR/run_mac.sh"
fi
