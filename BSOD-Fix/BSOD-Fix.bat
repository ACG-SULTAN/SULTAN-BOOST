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
REM  BSOD-FIX by Ahmad Sultan
REM  Finds out WHY your PC got a Blue Screen, and helps fix it.
REM  Just double-click this file. It asks for admin rights itself.
REM ============================================================
set "SELF=%~f0"
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([System.IO.File]::ReadAllText($env:SELF))"
exit /b
#>

# ---------------- PowerShell part ----------------

# Common Blue Screen stop codes, explained in plain English
$StopCodes = @{
    0x0A  = @('IRQL_NOT_LESS_OR_EQUAL',              'Usually a faulty or old driver.')
    0x1A  = @('MEMORY_MANAGEMENT',                   'Often a RAM problem. Run the memory test (option 5).')
    0x1E  = @('KMODE_EXCEPTION_NOT_HANDLED',         'Usually a faulty driver.')
    0x3B  = @('SYSTEM_SERVICE_EXCEPTION',            'Driver or damaged system files. Run the repair (option 3).')
    0x50  = @('PAGE_FAULT_IN_NONPAGED_AREA',         'RAM, disk or a faulty driver.')
    0x7B  = @('INACCESSIBLE_BOOT_DEVICE',            'Windows cannot read the disk. Check the disk (option 4).')
    0x7E  = @('SYSTEM_THREAD_EXCEPTION_NOT_HANDLED', 'Usually a faulty driver, often graphics.')
    0x9F  = @('DRIVER_POWER_STATE_FAILURE',          'A driver failed during sleep or wake-up.')
    0xC2  = @('BAD_POOL_CALLER',                     'Usually a faulty driver.')
    0xD1  = @('DRIVER_IRQL_NOT_LESS_OR_EQUAL',       'A faulty driver, very often network or Wi-Fi.')
    0xEF  = @('CRITICAL_PROCESS_DIED',               'Damaged system files or disk. Run the repair (option 3).')
    0x116 = @('VIDEO_TDR_FAILURE',                   'Graphics driver crashed. Update the graphics driver.')
    0x124 = @('WHEA_UNCORRECTABLE_ERROR',            'Hardware error. Check temperatures, overclocking and power.')
    0x133 = @('DPC_WATCHDOG_VIOLATION',              'A driver or SSD firmware got stuck. Update drivers and SSD firmware.')
    0x139 = @('KERNEL_SECURITY_CHECK_FAILURE',       'Driver or damaged system files. Run the repair (option 3).')
}

function Pause-Here {
    Write-Host ""
    Read-Host "Press Enter to go back to the menu" | Out-Null
}

function Show-Banner {
    Clear-Host
    Write-Host ""
    Write-Host "  ===================================================" -ForegroundColor Cyan
    Write-Host "     BSOD-FIX  |  Blue Screen helper  |  by Ahmad Sultan" -ForegroundColor Cyan
    Write-Host "  ===================================================" -ForegroundColor Cyan
    Write-Host ""
}

function Show-Crashes {
    Write-Host ""
    Write-Host "Looking for Blue Screens and sudden shutdowns ..." -ForegroundColor Yellow
    $events = Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-Kernel-Power'; Id = 41 } -MaxEvents 30 -ErrorAction SilentlyContinue

    if (-not $events) {
        Write-Host ""
        Write-Host "Good news: no crashes or sudden shutdowns were found." -ForegroundColor Green
        return
    }

    $blue = 0; $power = 0
    Write-Host ""
    foreach ($e in $events) {
        $code = 0
        try { $code = [int64]$e.Properties[0].Value } catch { }
        $time = $e.TimeCreated.ToString('yyyy-MM-dd HH:mm')
        if ($code -ne 0) {
            $blue++
            $hex = '0x{0:X8}' -f $code
            if ($StopCodes.ContainsKey([int]$code)) {
                $name = $StopCodes[[int]$code][0]; $tip = $StopCodes[[int]$code][1]
            } else {
                $name = 'Unknown stop code'; $tip = 'Search the code online, or run options 3 and 6.'
            }
            Write-Host ("[BLUE SCREEN] {0}  {1}  {2}" -f $time, $hex, $name) -ForegroundColor Red
            Write-Host ("              -> {0}" -f $tip) -ForegroundColor Gray
        } else {
            $power++
            Write-Host ("[SHUTDOWN]    {0}  PC turned off without shutting down properly" -f $time) -ForegroundColor DarkYellow
        }
    }
    Write-Host ""
    Write-Host ("Found {0} Blue Screen(s) and {1} sudden shutdown(s)." -f $blue, $power) -ForegroundColor Cyan
    if ($power -gt 0) {
        Write-Host "Sudden shutdowns without a code are often: power loss, an empty battery," -ForegroundColor Gray
        Write-Host "holding the power button, overheating or a frozen PC." -ForegroundColor Gray
    }
}

function Show-Dumps {
    Write-Host ""
    $dir = Join-Path $env:SystemRoot 'Minidump'
    $dumps = Get-ChildItem -Path $dir -Filter *.dmp -ErrorAction SilentlyContinue | Sort-Object LastWriteTime -Descending | Select-Object -First 10
    if (-not $dumps) {
        Write-Host "No crash dump files found in $dir." -ForegroundColor Green
        return
    }
    Write-Host "Crash dump files (newest first):" -ForegroundColor Yellow
    foreach ($d in $dumps) {
        Write-Host ("  {0}   {1}" -f $d.LastWriteTime.ToString('yyyy-MM-dd HH:mm'), $d.Name)
    }
    Write-Host ""
    Write-Host "Tip: experts can open these files with the free tool WinDbg from the Microsoft Store." -ForegroundColor Gray
}

function Repair-Windows {
    Write-Host ""
    Write-Host "[1/2] DISM is repairing the Windows image (5-15 min) ..." -ForegroundColor Yellow
    DISM /Online /Cleanup-Image /RestoreHealth
    Write-Host ""
    Write-Host "[2/2] SFC is checking and fixing system files (5-15 min) ..." -ForegroundColor Yellow
    sfc /scannow
    Write-Host ""
    Write-Host "Done. Restart the PC when you can." -ForegroundColor Green
}

function Check-Disk {
    Write-Host ""
    Write-Host "Checking the C: disk for errors (read-only) ..." -ForegroundColor Yellow
    chkdsk C: /scan
    Write-Host ""
    Write-Host "If errors were found, open Command Prompt as admin, run  chkdsk C: /f  and restart." -ForegroundColor Gray
}

function Test-Memory {
    Write-Host ""
    Write-Host "Opening Windows Memory Diagnostic." -ForegroundColor Yellow
    Write-Host "Choose 'Restart now and check for problems'. Save your work first!" -ForegroundColor Gray
    Write-Host "The result is shown after the restart." -ForegroundColor Gray
    Start-Process mdsched.exe
}

function Show-BadDrivers {
    Write-Host ""
    Write-Host "Looking for devices with driver problems ..." -ForegroundColor Yellow
    $bad = Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue | Where-Object { $_.Status -ne 'OK' -and $_.Status -ne 'Unknown' }
    if (-not $bad) {
        Write-Host "All devices are working normally." -ForegroundColor Green
        return
    }
    foreach ($b in $bad) {
        Write-Host ("  [{0}] {1}  ({2})" -f $b.Status, $b.FriendlyName, $b.Class) -ForegroundColor Red
    }
    Write-Host ""
    Write-Host "Fix: update these drivers with Windows Update (option 7) or from your PC maker's website." -ForegroundColor Gray
}

function Main {
    $isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
    if (-not $isAdmin) {
        Write-Host "BSOD-FIX needs administrator rights. Click 'Yes' in the next window." -ForegroundColor Yellow
        Start-Process -FilePath $env:SELF -Verb RunAs
        return
    }

    while ($true) {
        Show-Banner
        Write-Host "  1 - Show my Blue Screens and what caused them (start here)"
        Write-Host "  2 - Show crash dump files"
        Write-Host "  3 - Repair Windows system files (DISM + SFC)"
        Write-Host "  4 - Check the disk for errors"
        Write-Host "  5 - Test the memory (RAM) - needs a restart"
        Write-Host "  6 - Find devices with driver problems"
        Write-Host "  7 - Open Windows Update (drivers and fixes)"
        Write-Host "  0 - Exit"
        Write-Host ""
        $choice = Read-Host "Type a number and press Enter"
        switch ($choice) {
            '1' { Show-Crashes;    Pause-Here }
            '2' { Show-Dumps;      Pause-Here }
            '3' { Repair-Windows;  Pause-Here }
            '4' { Check-Disk;      Pause-Here }
            '5' { Test-Memory;     Pause-Here }
            '6' { Show-BadDrivers; Pause-Here }
            '7' { Start-Process 'ms-settings:windowsupdate' }
            '0' { return }
        }
    }
}

Main
