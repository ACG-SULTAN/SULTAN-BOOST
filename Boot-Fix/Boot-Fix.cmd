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
chcp 65001 >nul 2>&1
title AHMAD SULTAN - BOOT FIX
setlocal EnableDelayedExpansion
color 0E
call :banner

:: Kjører vi i gjenopprettingsmiljøet (WinRE)? Der er systemdisken X:
if /i "%SystemDrive%"=="X:" goto winre

:: ---- Må kjøres som administrator i vanlig Windows ----
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo  Denne filen må kjøres som administrator.
    echo  Høyreklikk filen og velg "Kjør som administrator".
    echo.
    pause
    exit /b 1
)

:meny
cls
call :banner
echo   1 - Sjekk og reparer Windows (disk + DISM + SFC)
echo.
echo   2 - Installer det som mangler for spill og programmer
echo       (Visual C++, DirectX, .NET, Windows-oppdateringer)
echo.
echo   3 - Ta backup av oppstartsinnstillingene (BCD)
echo.
echo   4 - Start PC-en i reparasjonsmodus (Oppstartsreparasjon)
echo.
echo   0 - Avslutt
echo.
set "valg="
set /p valg="Skriv et tall og trykk Enter: "

if "%valg%"=="1" goto sjekk
if "%valg%"=="2" goto installer
if "%valg%"=="3" goto bcdbackup
if "%valg%"=="4" goto tilwinre
if "%valg%"=="0" exit /b 0
goto meny

:: =========================================================
:sjekk
echo.
echo [1/3] Sjekker disken for feil (bare lesing) ...
chkdsk C: /scan
echo.
echo [2/3] DISM reparerer Windows-bildet (5-15 min) ...
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo [3/3] SFC sjekker systemfiler (5-15 min) ...
sfc /scannow
echo.
echo  Hvis chkdsk fant feil: kjør  chkdsk C: /f  og start på nytt.
pause
goto meny

:: =========================================================
:installer
echo.
where winget >nul 2>&1
if errorlevel 1 (
    echo  Fant ikke winget. Oppdater "App Installer" i Microsoft Store først.
    pause
    goto meny
)
echo [1/5] Visual C++ (ARM64 + x64 + x86) ...
winget install --id Microsoft.VCRedist.2015+.arm64 -e --silent --accept-package-agreements --accept-source-agreements
winget install --id Microsoft.VCRedist.2015+.x64 -e --silent --accept-package-agreements --accept-source-agreements
winget install --id Microsoft.VCRedist.2015+.x86 -e --silent --accept-package-agreements --accept-source-agreements
echo [2/5] DirectX End-User Runtime ...
winget install --id Microsoft.DirectX -e --silent --accept-package-agreements --accept-source-agreements
echo [3/5] .NET Desktop Runtime 8 ...
winget install --id Microsoft.DotNet.DesktopRuntime.8 -e --silent --accept-package-agreements --accept-source-agreements
echo [4/5] Oppdaterer programmer som allerede er installert ...
winget upgrade --all --silent --accept-package-agreements --accept-source-agreements
echo [5/5] Ber Windows Update se etter oppdateringer ...
UsoClient StartScan >nul 2>&1
start ms-settings:windowsupdate
echo.
echo  Ferdig. Feilmeldinger om "allerede installert" er helt normale.
pause
goto meny

:: =========================================================
:bcdbackup
set "BCDMAPPE=%USERPROFILE%\Documents\Ahmad-Boot-Backup"
if not exist "%BCDMAPPE%" mkdir "%BCDMAPPE%"
bcdedit /export "%BCDMAPPE%\BCD-backup"
echo.
echo  Backup lagret i: %BCDMAPPE%
pause
goto meny

:: =========================================================
:tilwinre
echo.
echo  PC-en starter nå på nytt i reparasjonsmodus.
echo  Der velger du:  Feilsøking  ^>  Avanserte alternativer  ^>  Oppstartsreparasjon
echo.
echo  NB: Du kan bli bedt om BitLocker-gjenopprettingsnøkkel.
echo      Finn den på  aka.ms/myrecoverykey  (logg inn med Microsoft-kontoen din)
echo      FØR du fortsetter.
echo.
set "svar="
set /p svar="Skriv JA for å starte på nytt nå: "
if /i not "%svar%"=="JA" goto meny
shutdown /r /o /f /t 0
exit /b 0

:: =========================================================
::  WinRE-MODUS: brukes når PC-en ikke vil starte Windows.
::  Kopier filen til en USB-pinne, start i reparasjonsmodus,
::  velg Ledetekst og kjør filen derfra.
:: =========================================================
:winre
echo.
echo  [Reparasjonsmodus] Leter etter Windows-disken ...
set "WINDISK="
for %%D in (C D E F G H I J K L M N O P) do (
    if exist "%%D:\Windows\System32\winload.efi" if not defined WINDISK set "WINDISK=%%D:"
)
if not defined WINDISK (
    echo  Fant ikke Windows. Disken kan være låst med BitLocker.
    echo  Lås opp med:  manage-bde -unlock C: -RecoveryPassword DIN-NØKKEL
    pause
    exit /b 1
)
echo  Fant Windows på !WINDISK!
echo.
echo  [1/3] Sjekker og retter diskfeil ...
chkdsk !WINDISK! /f
echo.
echo  [2/3] Gjenoppbygger oppstartsfilene (UEFI) ...
bcdboot !WINDISK!\Windows /f UEFI
echo.
echo  [3/3] Reparerer systemfiler ...
sfc /scannow /offbootdir=!WINDISK!\ /offwindir=!WINDISK!\Windows
echo.
echo  Ferdig! Lukk vinduet og velg "Fortsett" for å starte Windows.
pause
exit /b 0

:: =========================================================
:banner
echo.
echo   ==============================================================
echo.
echo        ###   #   #  #   #   ###   ####
echo       #   #  #   #  ## ##  #   #  #   #
echo       #####  #####  # # #  #####  #   #
echo       #   #  #   #  #   #  #   #  #   #
echo       #   #  #   #  #   #  #   #  ####
echo.
echo                     ---  S U L T A N  ---
echo.
echo                  BOOT FIX  ^|  BY AHMAD SULTAN
echo   ==============================================================
echo.
exit /b 0
