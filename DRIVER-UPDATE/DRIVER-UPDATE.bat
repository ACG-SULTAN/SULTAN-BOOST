<# :
@echo off
REM ============================================================
REM  Made by: Ahmad Sultan  (GitHub: ACG-SULTAN)
REM  Original source / Hentet fra:
REM  https://github.com/ACG-SULTAN/SULTAN-BOOST
REM  If you share this file, please keep this text and link.
REM ============================================================
REM  DISCLAIMER: Use at your own risk. This tool is provided "AS IS",
REM  without any warranty. The author (Ahmad Sultan) is NOT
REM  responsible for any damage, data loss or problems with your PC.
REM  By running this file, you accept full responsibility yourself.
REM  ANSVARSFRASKRIVELSE: Bruk paa eget ansvar. Forfatteren er IKKE
REM  ansvarlig for skade, tap av data eller feil paa PC-en din.
REM ============================================================
REM ============================================================
REM  DRIVER-UPDATE by Ahmad Sultan
REM  Checks your PC, finds missing drivers and installs the newest
REM  drivers and Windows updates. Great for a new PC, a fresh
REM  Windows install, or after you change a part (GPU, disk ...).
REM  Just double-click this file. It asks for admin rights itself.
REM ============================================================
set "SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([System.IO.File]::ReadAllText($env:SELF))"
exit /b
#>

# ---------------- PowerShell part ----------------

function Pause-Here {
    Write-Host ""
    Read-Host "Press Enter to go back to the menu" | Out-Null
}

function Show-Banner {
    Clear-Host
    Write-Host ""
    Write-Host "  =======================================================" -ForegroundColor Cyan
    Write-Host "     DRIVER-UPDATE  |  Drivers + Windows Update  |  by Ahmad Sultan" -ForegroundColor Cyan
    Write-Host "  =======================================================" -ForegroundColor Cyan
    Write-Host "     github.com/ACG-SULTAN/SULTAN-BOOST" -ForegroundColor DarkGray
    Write-Host ""
}

# ---------- 1) PC info and problem devices ----------
function Get-PcReport {
    $lines = New-Object System.Collections.Generic.List[string]
    $os   = Get-CimInstance Win32_OperatingSystem
    $cpu  = Get-CimInstance Win32_Processor | Select-Object -First 1
    $ram  = (Get-CimInstance Win32_PhysicalMemory | Measure-Object -Property Capacity -Sum).Sum
    $mb   = Get-CimInstance Win32_BaseBoard
    $pc   = Get-CimInstance Win32_ComputerSystem
    $lines.Add("Windows      : $($os.Caption) (build $($os.BuildNumber))")
    $lines.Add("PC model     : $($pc.Manufacturer) $($pc.Model)")
    $lines.Add("Motherboard  : $($mb.Manufacturer) $($mb.Product)")
    $lines.Add("Processor    : $($cpu.Name.Trim())")
    $lines.Add("RAM          : $([math]::Round($ram / 1GB)) GB")
    foreach ($g in Get-CimInstance Win32_VideoController) {
        $date = ""
        if ($g.DriverDate) { $date = ([datetime]$g.DriverDate).ToString("yyyy-MM-dd") }
        $lines.Add("Graphics     : $($g.Name)  (driver $($g.DriverVersion), $date)")
    }
    foreach ($d in Get-CimInstance Win32_DiskDrive) {
        $lines.Add("Disk         : $($d.Model)  ($([math]::Round($d.Size / 1GB)) GB)")
    }
    $lines.Add("")
    $bad = Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.Status -ne 'OK' -and $_.Status -ne 'Unknown' }
    if ($bad) {
        $lines.Add("Devices with a problem or a missing driver:")
        foreach ($b in $bad) { $lines.Add("  [!] $($b.FriendlyName)  ($($b.Class), status: $($b.Status))") }
    } else {
        $lines.Add("All devices have a working driver.")
    }
    return $lines
}

function Show-PcInfo {
    Show-Banner
    Write-Host "Checking your PC ..." -ForegroundColor Yellow
    Write-Host ""
    foreach ($l in Get-PcReport) {
        if ($l.Contains("[!]")) { Write-Host $l -ForegroundColor Red }
        elseif ($l.StartsWith("All devices")) { Write-Host $l -ForegroundColor Green }
        else { Write-Host $l }
    }
}

# ---------- 2) Find new hardware ----------
function Invoke-HardwareScan {
    Write-Host ""
    Write-Host "Looking for new or changed hardware ..." -ForegroundColor Yellow
    pnputil /scan-devices | Out-Null
    if ($LASTEXITCODE -ne 0) {
        # Older Windows 10 without /scan-devices
        Write-Host "  (Quick scan not supported on this Windows version, skipped.)" -ForegroundColor DarkYellow
    } else {
        Write-Host "  Done." -ForegroundColor Green
    }
}

# ---------- 3) Windows Update: drivers and/or updates ----------
function Install-FromWindowsUpdate {
    param([bool]$DriversOnly)

    if (Test-PendingReboot) {
        Write-Host ""
        Write-Host "Windows is waiting for a restart from an earlier update." -ForegroundColor Yellow
        Write-Host "Some updates may fail until you restart. Restart first if anything fails." -ForegroundColor DarkYellow
    }
    $what = if ($DriversOnly) { "driver updates" } else { "Windows updates and drivers" }
    Write-Host ""
    Write-Host "Searching Windows Update for $what ..." -ForegroundColor Yellow
    Write-Host "  This can take a few minutes. Please wait." -ForegroundColor DarkGray

    try {
        $session  = New-Object -ComObject Microsoft.Update.Session
        $searcher = $session.CreateUpdateSearcher()
        $searcher.ServerSelection = 2   # Windows Update online
        $criteria = "IsInstalled=0 and IsHidden=0"
        if ($DriversOnly) { $criteria += " and Type='Driver'" }
        $result = $searcher.Search($criteria)
    } catch {
        Write-Host "  Could not reach Windows Update. Check your internet and try again." -ForegroundColor Red
        Write-Host "  ($($_.Exception.Message))" -ForegroundColor DarkGray
        return $false
    }

    if ($result.Updates.Count -eq 0) {
        Write-Host "  Everything is already up to date." -ForegroundColor Green
        return $false
    }

    $list = New-Object -ComObject Microsoft.Update.UpdateColl
    Write-Host ""
    Write-Host "  Found $($result.Updates.Count):" -ForegroundColor Cyan
    foreach ($u in $result.Updates) {
        Write-Host "   - $($u.Title)"
        if (-not $u.EulaAccepted) { $u.AcceptEula() }
        [void]$list.Add($u)
    }

    Write-Host ""
    Write-Host "Downloading ..." -ForegroundColor Yellow
    $dl = $session.CreateUpdateDownloader()
    $dl.Updates = $list
    [void]$dl.Download()

    Write-Host "Installing ..." -ForegroundColor Yellow
    $inst = $session.CreateUpdateInstaller()
    $inst.Updates = $list
    $res = $inst.Install()

    $failed = 0
    for ($i = 0; $i -lt $list.Count; $i++) {
        $r = $res.GetUpdateResult($i)
        if ($r.ResultCode -eq 2 -or $r.ResultCode -eq 3) {
            Write-Host "  [OK]     $($list.Item($i).Title)" -ForegroundColor Green
        } else {
            $failed++
            $hex = '0x{0:X8}' -f ($r.HResult -band 0xFFFFFFFF)
            Write-Host "  [Failed] $($list.Item($i).Title)" -ForegroundColor Red
            Write-Host "           Error $hex : $(Get-ErrorHint $hex)" -ForegroundColor DarkYellow
        }
    }
    if ($failed -gt 0) { Start-WindowsOwnUpdate }
    return [bool]$res.RebootRequired
}

# Plain-English hints for common Windows Update error codes
function Get-ErrorHint([string]$hex) {
    switch ($hex) {
        '0x80070070' { 'Not enough free disk space. Free up space and try again.' }
        '0x80070005' { 'Access denied. Run the tool as administrator.' }
        '0x80073712' { 'Damaged Windows files. Run option 8 (repair), then try again.' }
        '0x800F081F' { 'Damaged Windows files. Run option 8 (repair), then try again.' }
        '0x800F0922' { 'Could not finish installing. Restart the PC and try again.' }
        '0x8024200D' { 'The download was not complete. Try again.' }
        '0x80240022' { 'All updates failed. Run option 8 (repair), then try again.' }
        '0x80242016' { 'A restart is waiting. Restart the PC and try again.' }
        '0x80070BC2' { 'A restart is waiting. Restart the PC and try again.' }
        default      { 'Big Windows updates are often installed by Windows itself. See below.' }
    }
}

# Hand the failed update over to Windows' own updater (works best for big monthly updates)
function Start-WindowsOwnUpdate {
    Write-Host ""
    Write-Host "Some updates could not be installed from here." -ForegroundColor Yellow
    Write-Host "Big monthly Windows updates are often installed best by Windows itself." -ForegroundColor Yellow
    Write-Host "Starting Windows' own update and opening the Windows Update page ..." -ForegroundColor Yellow
    Start-Process "$env:SystemRoot\System32\UsoClient.exe" -ArgumentList "StartInteractiveScan" -WindowStyle Hidden -ErrorAction SilentlyContinue
    Start-Process "ms-settings:windowsupdate"
    Write-Host "  On that page, click 'Check for updates' or 'Retry', then restart when it asks." -ForegroundColor Cyan
    Write-Host "  If it keeps failing, restart the PC, run option 8 (repair), and try again." -ForegroundColor DarkGray
}

# Is Windows already waiting for a restart?
function Test-PendingReboot {
    return (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired') -or
           (Test-Path 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending')
}

# ---------- 8) Repair Windows Update ----------
function Repair-WindowsUpdate {
    Write-Host ""
    Write-Host "Repairing Windows Update. This resets its download cache." -ForegroundColor Yellow
    Write-Host "Your files and installed programs are NOT touched." -ForegroundColor DarkGray
    $svcs = 'wuauserv','bits','cryptsvc','msiserver'
    foreach ($s in $svcs) { Stop-Service -Name $s -Force -ErrorAction SilentlyContinue }
    $stamp = Get-Date -Format 'yyyyMMdd-HHmmss'
    foreach ($d in "$env:SystemRoot\SoftwareDistribution", "$env:SystemRoot\System32\catroot2") {
        if (Test-Path $d) {
            try { Rename-Item -Path $d -NewName ((Split-Path $d -Leaf) + ".old-$stamp") -ErrorAction Stop
                  Write-Host "  [OK] Reset $(Split-Path $d -Leaf)" -ForegroundColor Green }
            catch { Write-Host "  [Info] Could not reset $(Split-Path $d -Leaf) (in use). Restart and try again." -ForegroundColor DarkYellow }
        }
    }
    foreach ($s in $svcs) { Start-Service -Name $s -ErrorAction SilentlyContinue }
    Write-Host "  Checking Windows system files (DISM). This can take 10-20 minutes ..." -ForegroundColor Yellow
    DISM /Online /Cleanup-Image /RestoreHealth
    Write-Host ""
    Write-Host "Done. Restart the PC, then run option 1 again." -ForegroundColor Green
}

# ---------- 4) Graphics card driver page ----------
function Open-GpuDriverPage {
    Write-Host ""
    $opened = $false
    foreach ($g in Get-CimInstance Win32_VideoController) {
        $n = $g.Name
        if ($n -match 'NVIDIA') {
            Write-Host "NVIDIA card found: $n" -ForegroundColor Cyan
            Start-Process "https://www.nvidia.com/en-us/software/nvidia-app/"; $opened = $true
        } elseif ($n -match 'AMD|Radeon') {
            Write-Host "AMD card found: $n" -ForegroundColor Cyan
            Start-Process "https://www.amd.com/en/support/download/drivers.html"; $opened = $true
        } elseif ($n -match 'Intel') {
            Write-Host "Intel graphics found: $n" -ForegroundColor Cyan
            Start-Process "https://www.intel.com/content/www/us/en/support/detect.html"; $opened = $true
        } else {
            Write-Host "Graphics found: $n" -ForegroundColor Cyan
            Write-Host "  For this graphics chip, Windows Update gives the newest driver (option 1 or 3)." -ForegroundColor DarkGray
        }
    }
    if ($opened) {
        Write-Host ""
        Write-Host "The official driver page opened in your browser. Download the newest driver there." -ForegroundColor Green
        Write-Host "Gaming tip: graphics card makers' own drivers are often newer than Windows Update." -ForegroundColor DarkGray
    }
}

# ---------- 5) Save report ----------
function Save-Report {
    $file = Join-Path ([Environment]::GetFolderPath('Desktop')) ("PC-report-" + (Get-Date -Format "yyyy-MM-dd") + ".txt")
    $text = @("DRIVER-UPDATE report  -  $(Get-Date)", "github.com/ACG-SULTAN/SULTAN-BOOST", "") + (Get-PcReport)
    $text | Set-Content -Path $file -Encoding UTF8
    Write-Host ""
    Write-Host "Report saved on your Desktop:" -ForegroundColor Green
    Write-Host "  $file"
}

function Ask-Restart {
    param([bool]$Needed)
    if ($Needed) {
        Write-Host ""
        Write-Host "A restart is needed to finish the installation." -ForegroundColor Yellow
        $a = Read-Host "Restart now? (Y/N)"
        if ($a -match '^[YyJj]') { Restart-Computer -Force }
    }
}

# ---------------- Start ----------------
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Host "DRIVER-UPDATE needs administrator rights. Click 'Yes' in the next window." -ForegroundColor Yellow
    Start-Process -FilePath $env:SELF -Verb RunAs
    return
}

while ($true) {
    Show-Banner
    Write-Host "  1) AUTO: do everything (scan hardware + drivers + Windows updates)" -ForegroundColor Green
    Write-Host "  2) Show my PC and devices with missing drivers"
    Write-Host "  3) Install driver updates only"
    Write-Host "  4) Install all Windows updates (includes drivers)"
    Write-Host "  5) Find new hardware (after changing a part)"
    Write-Host "  6) Open the official graphics card driver page"
    Write-Host "  7) Save a PC report to the Desktop"
    Write-Host "  8) Repair Windows Update (if updates keep failing)"
    Write-Host "  0) Exit"
    Write-Host ""
    $c = Read-Host "Choose a number and press Enter"

    switch ($c) {
        '1' {
            Show-Banner
            Invoke-HardwareScan
            $r1 = Install-FromWindowsUpdate -DriversOnly $true
            $r2 = Install-FromWindowsUpdate -DriversOnly $false
            Write-Host ""
            Write-Host "---------------- Result ----------------" -ForegroundColor Cyan
            foreach ($l in Get-PcReport) {
                if ($l.Contains("[!]")) { Write-Host $l -ForegroundColor Red }
                elseif ($l.StartsWith("All devices")) { Write-Host $l -ForegroundColor Green }
                else { Write-Host $l }
            }
            Ask-Restart ($r1 -or $r2)
            Pause-Here
        }
        '2' { Show-PcInfo; Pause-Here }
        '3' { Show-Banner; Ask-Restart (Install-FromWindowsUpdate -DriversOnly $true); Pause-Here }
        '4' { Show-Banner; Ask-Restart (Install-FromWindowsUpdate -DriversOnly $false); Pause-Here }
        '5' { Show-Banner; Invoke-HardwareScan; Show-PcInfo; Pause-Here }
        '6' { Show-Banner; Open-GpuDriverPage; Pause-Here }
        '7' { Save-Report; Pause-Here }
        '8' { Show-Banner; Repair-WindowsUpdate; Ask-Restart $true; Pause-Here }
        '0' { return }
        default { }
    }
}
