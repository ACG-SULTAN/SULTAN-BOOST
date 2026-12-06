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
REM  PC-PERFORMANCE - works for ALL games and programs.
REM  Just double-click this ONE file. No other file is needed.
REM ============================================================
powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-Expression ([System.IO.File]::ReadAllText('%~f0'))"
exit /b
#>

# ---------------- PowerShell part ----------------

# Apps to close while gaming. Put # in front of a line to keep that app open.
$appsToClose = @(
    "msedge",              # Microsoft Edge
    "wallpaper64",         # Animated wallpaper
    "wallpaper32",
    "webwallpaper32",
    "Lively",              # Lively Wallpaper
    "OneDrive",            # OneDrive sync
    "WhatsApp",            # WhatsApp
    "PhoneExperienceHost", # Phone Link
    "ms-teams",            # Microsoft Teams
    "Spotify",             # Spotify
    "LdBoxHeadless",       # LDPlayer (Android emulator)
    "dnplayer"             # LDPlayer
    # "Discord",           # Remove # to close Discord too
    # "claude"             # Remove # to close the Claude app too
)

# Programs that should never be boosted
$skip = @("explorer","cmd","powershell","pwsh","conhost","WindowsTerminal",
          "OpenConsole","ShellExperienceHost","StartMenuExperienceHost",
          "SearchHost","ApplicationFrameHost","Idle","System")

Add-Type @"
using System;
using System.Runtime.InteropServices;
public class FgWin {
    [DllImport("user32.dll")] public static extern IntPtr GetForegroundWindow();
    [DllImport("user32.dll")] public static extern uint GetWindowThreadProcessId(IntPtr hWnd, out uint pid);
}
"@

Write-Host ""
Write-Host "========= PC PERFORMANCE =========" -ForegroundColor Cyan
Write-Host ""

# 1) Close the apps in the list
foreach ($app in $appsToClose) {
    $procs = Get-Process -Name $app -ErrorAction SilentlyContinue
    if ($procs) {
        $procs | Stop-Process -Force -ErrorAction SilentlyContinue
        Write-Host "[Closed]  $app" -ForegroundColor Green
    }
}

# 2) Wait so you can click on your game or program
Write-Host ""
Write-Host "Click on your GAME or PROGRAM now!" -ForegroundColor Yellow
for ($i = 8; $i -ge 1; $i--) {
    Write-Host "  Boosting in $i ..." -ForegroundColor Yellow
    Start-Sleep -Seconds 1
}

# 3) Find the window in front and give it HIGH priority
[uint32]$pid0 = 0
[void][FgWin]::GetWindowThreadProcessId([FgWin]::GetForegroundWindow(), [ref]$pid0)
$target = Get-Process -Id $pid0 -ErrorAction SilentlyContinue

if ($target -and ($skip -notcontains $target.ProcessName)) {
    try {
        $target.PriorityClass = [System.Diagnostics.ProcessPriorityClass]::High
        Write-Host ""
        Write-Host "[Boost]   $($target.ProcessName) now has HIGH priority" -ForegroundColor Green
    } catch {
        Write-Host "[Info]    Could not boost $($target.ProcessName)" -ForegroundColor DarkYellow
    }

    # Close Wargaming Game Center if World of Tanks Blitz is the boosted game
    if ($target.ProcessName -eq "wotblitz") {
        Get-Process -Name "wgc" -ErrorAction SilentlyContinue |
            Stop-Process -Force -ErrorAction SilentlyContinue
        Write-Host "[Closed]  Wargaming Game Center" -ForegroundColor Green
    }
} else {
    Write-Host ""
    Write-Host "[Info]    No game was in front. Run again and click your game during the countdown." -ForegroundColor DarkYellow
}

# 4) Show free memory
$os = Get-CimInstance Win32_OperatingSystem
$freeGB  = [math]::Round($os.FreePhysicalMemory / 1MB, 1)
$totalGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 1)
Write-Host ""
Write-Host "Free memory (RAM): $freeGB GB of $totalGB GB" -ForegroundColor Cyan
Write-Host "Done. Have fun!" -ForegroundColor Cyan
Start-Sleep -Seconds 6
