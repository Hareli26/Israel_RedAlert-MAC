# 🔴 Red Alert Monitor v5.0 — macOS

> **נבנה על ידי הראלי דודאי — מרץ 2026**
> **גרסת macOS**

מערכת ניטור התרעות פיקוד העורף בזמן אמת לשולחן העבודה של macOS.

---

## 💻 דרישות מערכת

| דרישה | גרסה מינימלית |
|-------|--------------|
| macOS | 11 (Big Sur) ומעלה |
| Python | 3.9+ |
| PyQt5 | 5.15.0+ |
| PyQtWebEngine | 5.15.0+ |
| requests | 2.28.0+ |

---

## 🚀 הפעלה

### ⭐ אפשרות א׳ — התקנה מלאה (מומלץ)
```bash
chmod +x install_mac.sh
./install_mac.sh
```
מתקין ל-`~/Applications/RedAlertIDF`, יוצר LaunchAgent להפעלה אוטומטית עם כניסה, ויוצר קיצור דרך ב-Desktop.

### אפשרות ב׳ — הפעלה מהירה
```bash
chmod +x run_mac.sh
./run_mac.sh
```

### אפשרות ג׳ — Python ישיר
```bash
pip3 install -r requirements.txt
python3 red_alert.py
```

---

## 🔄 הפעלה אוטומטית עם macOS

### שיטה מומלצת — `install_mac.sh`
```bash
./install_mac.sh
```
יוצר LaunchAgent ב-`~/Library/LaunchAgents/com.redalert.monitor.plist`.

### שיטה חלופית — מתוך ההגדרות
1. פתח **⚙ הגדרות** מהווידג'ט הצף
2. סמן ✅ **"🚀 הפעל עם macOS (LaunchAgent)"**
3. לחץ **שמור**

---

## 📂 קבצים

```
RedAlertMonitor_mac/
├── red_alert.py          ← קוד מקור ראשי (macOS)
├── requirements.txt      ← תלויות Python
├── install_mac.sh        ← ✅ התקנה מלאה (מומלץ)
├── run_mac.sh            ← הפעלה מהירה
├── uninstall_mac.sh      ← הסרת התקנה
└── README.md             ← קובץ זה
```

### 📁 קבצי נתונים (נוצרים אוטומטית)
```
~/Library/Application Support/RedAlert/
├── config.json           ← הגדרות המשתמש
├── history.db            ← היסטוריית התרעות (SQLite)
├── crash.log             ← שגיאות Python
└── news_debug.log        ← לוג אבחון חדשות

~/Library/LaunchAgents/
└── com.redalert.monitor.plist  ← הפעלה אוטומטית
```

---

## 🔧 שינויים לעומת גרסת Windows

| Windows | macOS |
|---------|-------|
| `winsound.Beep()` | `afplay` + WAV synthesis |
| Registry autostart | LaunchAgent plist |
| Task Scheduler | `launchctl` |
| `%APPDATA%\RedAlert` | `~/Library/Application Support/RedAlert` |
| `C:\RedAlertIDF` | `~/Applications/RedAlertIDF` |
| `Segoe UI Emoji` font | `Apple Color Emoji` font |
| `Consolas` font | `Menlo` font |
| Admin elevation (UAC) | לא נדרש |

---

## 🗑️ הסרת התקנה

```bash
chmod +x uninstall_mac.sh
./uninstall_mac.sh
```

---

## 🛠️ פתרון בעיות

### PyQtWebEngine לא מותקן
```bash
pip3 install PyQtWebEngine
```
אם נכשל — מפה וגוגל שיתוף מיקום לא יעבדו, אבל שאר הפיצ'רים יפעלו.

### האפליקציה לא עולה עם macOS
```bash
launchctl list | grep redalert
```
אם לא מופיע:
```bash
launchctl load ~/Library/LaunchAgents/com.redalert.monitor.plist
```

### בדיקת לוגים
```bash
cat ~/Library/Application\ Support/RedAlert/crash.log
cat ~/Library/Logs/RedAlert/stderr.log
```

---

**נבנה על ידי הראלי דודאי — מרץ 2026**
*Python + PyQt5 🇮🇱*
