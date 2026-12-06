# DRIVER-UPDATE

Checks your PC, finds devices with missing drivers, and installs the **newest drivers and Windows updates** for you.

Great for:

- a **new PC** or a **fresh Windows install**
- after you **change a part**, for example a new graphics card, disk or Wi-Fi card
- a PC that has not been updated for a long time

## What it does

| Option | What happens |
|---|---|
| **1) AUTO** | Does everything in one go: looks for new hardware, installs driver updates, installs all Windows updates, then shows the result. **Start here.** |
| 2) Show my PC | Shows Windows version, PC model, processor, RAM, graphics card (with driver version and date), disks, and any device that has a problem or no driver. |
| 3) Drivers only | Searches Windows Update for driver updates only and installs them. |
| 4) All Windows updates | Installs every available Windows update, including drivers. |
| 5) Find new hardware | Makes Windows look for parts you just installed, then shows the device list. |
| 6) Graphics card page | Finds out if you have NVIDIA, AMD or Intel graphics and opens that company's official driver page. |
| 7) Save report | Saves the PC info as a text file on your Desktop. Useful if you ask someone for help. |
| 8) Repair Windows Update | Use this if updates keep failing. Resets Windows Update's download cache and repairs Windows system files (DISM). Your files and programs are not touched. |

If an update needs a restart, the tool asks you first. Nothing restarts without your OK.

## If an update fails

The tool shows the error code and what it means. Big monthly Windows updates (for example *"2026-11 Security Update"*) are sometimes installed best by Windows itself, so the tool then starts Windows' own update and opens the Windows Update page for you:

1. Click **Check for updates** or **Retry** on that page.
2. Restart the PC when it asks.
3. Still failing? Restart, run **option 8**, restart again, then run option 1.

## How to use

1. Connect the PC to the internet.
2. Double-click **DRIVER-UPDATE.bat**. Click **Yes** when Windows asks for admin rights.
3. Type **1** and press **Enter**.
4. Wait. The first time it can take 10–30 minutes, depending on how many updates there are.
5. Restart when it asks.

If Windows shows *"Windows protected your PC"*, click **More info → Run anyway**.

## Good to know

- All drivers come from **Microsoft's official Windows Update**. Option 6 opens only the official NVIDIA, AMD or Intel websites. Nothing is downloaded from unknown sites.
- **Gamers:** NVIDIA and AMD's own drivers (option 6) are often newer than the ones on Windows Update. Use both.
- **RAM does not need a driver.** After changing RAM, just check in option 2 that Windows sees the right amount.
- After a **new graphics card**, run option 1 first. If the game still runs badly, install the newest driver from option 6.
- Works on Windows 10 and Windows 11, including ARM PCs (for example Snapdragon). On ARM PCs the graphics driver comes through Windows Update.

## Disclaimer

Use at your own risk. This tool is provided "as is", without any warranty. The author is not responsible for any damage, data loss or problems with your PC. By running it, you accept full responsibility yourself.

Made by **Ahmad Sultan** · [github.com/ACG-SULTAN/SULTAN-BOOST](https://github.com/ACG-SULTAN/SULTAN-BOOST)
