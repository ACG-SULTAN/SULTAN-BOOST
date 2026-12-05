# kjor-msrt (Run MSRT)

"Kjør" is Norwegian for "run". This is a simple menu for Microsoft's **Malicious Software Removal Tool (MSRT)**, the free malware scanner that is already built into Windows (`mrt.exe`).

> Works without admin, but for a full, thorough scan right-click **kjor-msrt.cmd → Run as administrator**.
> The menu text is in Norwegian. The options are explained below.

## Menu options

| Option | What it does |
|---|---|
| **1** | Opens the normal MSRT window, where you choose the scan type yourself |
| **2** | **Quick scan** in the background (quiet) |
| **3** | **Full scan** in the background. This can take a long time. |
| **4** | Opens the **log** from the last scan in Notepad (`C:\Windows\debug\mrt.log`) |
| **0** | Exit |

## Safety

The tool only runs the **official** `mrt.exe` from `C:\Windows\System32`. If that file is missing, it stops and tells you to run Windows Update.

⚠️ Never run an `mrt.exe` that is located somewhere else on your PC. Fake versions in other folders can be malware.

## Good to know

- MSRT finds specific, widespread malware. It is **not** a replacement for real-time protection like Microsoft Defender.
- Microsoft updates MSRT every month through Windows Update.
