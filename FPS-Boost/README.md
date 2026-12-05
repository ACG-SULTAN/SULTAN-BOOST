# FPS-Boost

Windows settings tweaks that make games run smoother, **with automatic backup and undo**.

> Must be run as administrator: right-click **FPS-Boost.cmd → Run as administrator**.
> The menu text is in Norwegian. The options are explained below.

## Menu options

### 1 – Full FPS Boost (recommended)

Runs all nine steps below, then asks you to restart the PC.

| Step | What it changes |
|---|---|
| 1 | Creates a **System Restore point** ("Ahmad FPS Boost") and saves a **registry backup** to `Documents\Ahmad-FPS-Backup` |
| 2 | Turns **Game Mode** on |
| 3 | Turns off **Game DVR / background recording**, which costs FPS |
| 4 | Gives games higher **CPU and GPU priority** (multimedia scheduler) |
| 5 | Turns on **hardware-accelerated GPU scheduling**, if your graphics card supports it |
| 6 | Reduces Windows **animations and transparency** |
| 7 | Turns off **mouse acceleration**, for more precise aim |
| 8 | Stops **Microsoft Store apps from running in the background** |
| 9 | Deletes **temporary files** (user Temp and Windows Temp) |

### 2 – Close background programs now

Run this right before you play. It closes animated wallpapers, OneDrive, Phone Link, Widgets and Microsoft Edge. They start again the next time you restart the PC.

### 3 – Undo everything (restore from backup)

Restores all settings from the backup made in step 1. Restart the PC afterwards.
You can also use Windows **System Restore** and pick the point named **"Ahmad FPS Boost"**.

### 0 – Exit

## Good to know

- Restart the PC after option 1 so all changes take effect.
- Step 8 also stops notifications from some Store apps (for example Mail) while they are closed. Use option 3 if you want that back.
- Temp files that are in use are skipped. That is normal.
