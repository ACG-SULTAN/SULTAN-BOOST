# SULTAN-BOOST – Free Windows PC Tools by Ahmad Sultan

Free, simple Windows scripts that help you get more performance out of your PC, fix common problems and keep it clean. Each tool is a single file you double-click. No installation needed.

> **Note:** The text shown inside most tools is in **Norwegian** (PC-PERFORMANCE, BSOD-Fix and DRIVER-UPDATE are in English). The menus are numbered, so they are easy to use even if you don't read Norwegian. Each tool's README explains every option in English.

## The tools

| Tool | What it does | Needs admin? |
|---|---|---|
| [PC-PERFORMANCE](PC-PERFORMANCE/README.md) | Closes background apps and gives the game you are playing high CPU priority. Works with any game or program. | No |
| [DRIVER-UPDATE](DRIVER-UPDATE/README.md) | Checks your PC and installs the newest drivers and Windows updates automatically. For a new PC, a fresh Windows, or after changing a part. | Asks by itself |
| [BSOD-Fix](BSOD-Fix/README.md) | Finds out what caused your Blue Screen (stop code explained in plain English) and helps fix it. | Asks by itself |
| [FPS-Boost](FPS-Boost/README.md) | Windows tweaks for gaming (Game Mode, no Game DVR, GPU scheduling, fewer animations), with backup and undo. | Yes |
| [Max-Power](Max-Power/README.md) | Switches Windows to its highest-performance power settings while plugged in, with a one-click way back to normal. | Yes |
| [PC-Opprydding](PC-Opprydding/README.md) | PC cleanup and repair: virus scan, Windows repair (DISM + SFC), temp file cleanup. | Yes |
| [WiFi-Boost](WiFi-Boost/README.md) | Fixes slow or broken internet: flush DNS, renew IP, fast DNS, network reset, ping test. | Yes |
| [Boot-Fix](Boot-Fix/README.md) | Repairs Windows and startup problems, installs missing game runtimes, backs up boot settings. | Yes |
| [kjor-msrt](kjor-msrt/README.md) | Easy menu for Microsoft's built-in Malicious Software Removal Tool. | Recommended |

## How to run a tool

1. Download the file (or the whole repository as ZIP: green **Code** button → **Download ZIP**).
2. **Tools that need admin:** right-click the file → **Run as administrator**.
   **PC-PERFORMANCE:** just double-click it.
3. If Windows shows *"Windows protected your PC"*, click **More info → Run anyway**. This happens with any script downloaded from the internet.
4. Pick an option by typing its number and pressing **Enter**.

## Safety

- These are plain-text scripts. You can open any of them in Notepad and read exactly what it does before you run it.
- No tool deletes your personal files. Only temporary files are cleaned. Note that PC-Opprydding also empties the Recycle Bin.
- FPS-Boost makes a System Restore point and a registry backup first, and has an undo option.
- Max-Power and WiFi-Boost each have an option to set things back to normal.
- The tools only use standard Windows commands, but every PC is different.

## Disclaimer

**Use at your own risk.** These tools are provided "as is", without any warranty. The author is **not responsible** for any damage, data loss or problems with your PC. By running a tool, you accept full responsibility yourself. See the [LICENSE](LICENSE).

## Requirements

- Windows 10 or Windows 11
- Works on normal (Intel/AMD) PCs and on ARM PCs (for example Snapdragon X)

## License

[MIT License](LICENSE): free to use, share and change. If you improve something, a pull request is welcome!

Made by **Ahmad Sultan**.
