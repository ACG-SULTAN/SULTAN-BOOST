# Boot-Fix

Repairs Windows and startup problems, and installs the software that games and programs often need. It also works from the **Windows recovery screen** when the PC won't start.

> In normal Windows: right-click **Boot-Fix.cmd → Run as administrator**.
> The menu text is in Norwegian. The options are explained below.

## Menu options (normal Windows)

### 1 – Check and repair Windows

1. `chkdsk C: /scan` checks the disk for errors (read-only)
2. `DISM /RestoreHealth` repairs the Windows image (5–15 min)
3. `sfc /scannow` checks and fixes system files (5–15 min)

If chkdsk finds errors, run `chkdsk C: /f` and restart.

### 2 – Install what games and programs need

Uses **winget** (Windows' built-in package manager) to install:
- **Visual C++ Redistributables** (ARM64, x64 and x86)
- **DirectX End-User Runtime**
- **.NET Desktop Runtime 8**

It then **updates all installed programs** (`winget upgrade --all`) and opens **Windows Update**.
"Already installed" messages are normal.

> If winget is missing, update **App Installer** from the Microsoft Store.

### 3 – Back up boot settings (BCD)

Saves your boot configuration to `Documents\Ahmad-Boot-Backup`.

### 4 – Restart into repair mode

Restarts the PC into the Windows recovery screen. There, choose:
**Troubleshoot → Advanced options → Startup Repair**. You must type `JA` (Norwegian for "YES") to confirm.

⚠️ You may be asked for your **BitLocker recovery key**. Find it **before** you restart at **aka.ms/myrecoverykey** (sign in with your Microsoft account).

### 0 – Exit

## Recovery mode (when Windows won't start)

1. Copy **Boot-Fix.cmd** to a USB stick.
2. Start the PC into the recovery screen and open **Command Prompt**.
3. Run the file from the USB stick (for example `D:\Boot-Fix.cmd`).

The tool detects that it is in recovery mode and automatically:
1. Finds the Windows drive
2. Checks and fixes disk errors (`chkdsk /f`)
3. Rebuilds the startup files (`bcdboot … /f UEFI`)
4. Repairs system files offline (`sfc /offbootdir`)

If the drive is locked with BitLocker, unlock it first:
`manage-bde -unlock C: -RecoveryPassword YOUR-KEY`

## Good to know

- Option 2 changes installed software, because it updates all your programs. Skip it if you want to keep a program on an older version.
