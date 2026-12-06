# BSOD-Fix

Got a **Blue Screen of Death**? This tool finds out **what caused it** and helps you fix it, in plain English.

> Just double-click **BSOD-Fix.bat**. It asks for administrator rights by itself. Click **Yes**.

## Menu options

| Option | What it does |
|---|---|
| **1** | **Start here.** Lists your recent Blue Screens with the date, the stop code (for example `0x000000D1`) and what it usually means. It also shows sudden shutdowns. |
| **2** | Lists the crash dump files Windows saved in `C:\Windows\Minidump` |
| **3** | Repairs damaged Windows system files with **DISM** and **SFC** (10–30 minutes) |
| **4** | Checks the C: disk for errors (`chkdsk C: /scan`, read-only) |
| **5** | Opens **Windows Memory Diagnostic** to test your RAM. Needs a restart. |
| **6** | Finds devices with **driver problems** |
| **7** | Opens **Windows Update** to get new drivers and fixes |
| **0** | Exit |

## Stop codes the tool explains

| Stop code | Name | Usual cause |
|---|---|---|
| 0x0000000A | IRQL_NOT_LESS_OR_EQUAL | Faulty or old driver |
| 0x0000001A | MEMORY_MANAGEMENT | RAM problem |
| 0x0000001E | KMODE_EXCEPTION_NOT_HANDLED | Faulty driver |
| 0x0000003B | SYSTEM_SERVICE_EXCEPTION | Driver or damaged system files |
| 0x00000050 | PAGE_FAULT_IN_NONPAGED_AREA | RAM, disk or driver |
| 0x0000007B | INACCESSIBLE_BOOT_DEVICE | Windows cannot read the disk |
| 0x0000007E | SYSTEM_THREAD_EXCEPTION_NOT_HANDLED | Faulty driver, often graphics |
| 0x0000009F | DRIVER_POWER_STATE_FAILURE | Driver failed during sleep or wake-up |
| 0x000000C2 | BAD_POOL_CALLER | Faulty driver |
| 0x000000D1 | DRIVER_IRQL_NOT_LESS_OR_EQUAL | Faulty driver, often network or Wi-Fi |
| 0x000000EF | CRITICAL_PROCESS_DIED | Damaged system files or disk |
| 0x00000116 | VIDEO_TDR_FAILURE | Graphics driver crashed |
| 0x00000124 | WHEA_UNCORRECTABLE_ERROR | Hardware: heat, overclocking or power |
| 0x00000133 | DPC_WATCHDOG_VIOLATION | Driver or SSD firmware got stuck |
| 0x00000139 | KERNEL_SECURITY_CHECK_FAILURE | Driver or damaged system files |

## A simple plan to stop Blue Screens

1. Run **option 1** and read what it says about your stop code.
2. Run **option 7** and install all updates, including optional driver updates.
3. Run **option 3** to repair system files, then restart.
4. Still crashing? Run **option 5** (RAM test) and **option 4** (disk check).
5. If the Blue Screens started after you installed a new program or driver, uninstall it or use **System Restore**.

## Good to know

- The tool only **reads** information and runs Microsoft's own repair tools. It does not delete anything.
- "Sudden shutdown" with no stop code usually means power loss, an empty battery, holding the power button, overheating or a frozen PC.
- This is one file that contains both a small batch launcher and a PowerShell script.
