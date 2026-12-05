# PC-Opprydding (PC Cleanup & Repair)

"Opprydding" is Norwegian for "cleanup". This tool scans for viruses, repairs damaged Windows files and removes temporary files, all from one menu.

> Must be run as administrator: right-click **PC-Opprydding.cmd → Run as administrator**.
> The menu text is in Norwegian. The options are explained below.

## Menu options

### 1 – Full cleanup (recommended)

Runs options 2, 4 and 3 in a row. This can take **1–2 hours**, mostly because of the full virus scan.

### 2 – Virus scan only

Updates **Microsoft Defender** and runs a **full scan** (30–90 minutes). Threats are removed or quarantined automatically. You can see the results in **Windows Security → Protection history**.

### 3 – Delete temporary files only

- Deletes your user **Temp** folder and the **Windows Temp** folder
- **Empties the Recycle Bin.** ⚠️ Files in the Recycle Bin are deleted permanently. Check it first!

Files that are in use are skipped. That is normal.

### 4 – Repair Windows files only

Runs **DISM /RestoreHealth** and **SFC /scannow** (5–15 minutes each). These are Microsoft's own tools for finding and fixing damaged system files.

### 5 – Reset PC to factory settings

⚠️ Opens Windows' own **Reset this PC** window. You must type `JA` (Norwegian for "YES") to continue. In that window you choose between:
- **Keep my files:** removes apps and settings, keeps your personal files
- **Remove everything:** wipes the PC like new

**Back up your photos, documents and other important files first.**

### 0 – Exit

## Good to know

- Restart your PC after a full cleanup for the best result.
- Microsoft Defender must be your active antivirus for option 2 to work.
