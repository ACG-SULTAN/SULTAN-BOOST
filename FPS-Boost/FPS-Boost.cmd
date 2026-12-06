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
chcp 65001 >nul
title AHMAD SULTAN - FPS BOOST
setlocal
color 0D
call :banner

:: ---- Må kjøres som administrator ----
net session >nul 2>&1
if %errorlevel% neq 0 (
    echo.
    echo  Denne filen må kjøres som administrator.
    echo  Høyreklikk filen og velg "Kjør som administrator".
    echo.
    pause
    exit /b 1
)

set "BACKUP=%USERPROFILE%\Documents\Ahmad-FPS-Backup"

:meny
cls
call :banner
echo   1 - FULL FPS BOOST (anbefalt)
echo       Backup + alle triks under + rydding
echo.
echo   2 - Lukk bakgrunnsprogrammer NÅ (kjør rett før du spiller)
echo.
echo   3 - Sett ALT tilbake slik det var (fra backup)
echo.
echo   0 - Avslutt
echo.
set "valg="
set /p valg="Skriv et tall og trykk Enter: "

if "%valg%"=="1" goto boost
if "%valg%"=="2" goto lukk_meny
if "%valg%"=="3" goto tilbake
if "%valg%"=="0" exit /b 0
goto meny

:: =========================================================
:boost
echo.
echo [1/9] Lager gjenopprettingspunkt og backup ...
powershell -NoProfile -Command "Checkpoint-Computer -Description 'Ahmad FPS Boost' -RestorePointType MODIFY_SETTINGS -ErrorAction SilentlyContinue" >nul 2>&1
if not exist "%BACKUP%" mkdir "%BACKUP%"
reg export "HKCU\Software\Microsoft\GameBar" "%BACKUP%\gamebar.reg" /y >nul 2>&1
reg export "HKCU\System\GameConfigStore" "%BACKUP%\gameconfig.reg" /y >nul 2>&1
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" "%BACKUP%\gamedvr.reg" /y >nul 2>&1
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" "%BACKUP%\visual.reg" /y >nul 2>&1
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" "%BACKUP%\personalize.reg" /y >nul 2>&1
reg export "HKCU\Control Panel\Mouse" "%BACKUP%\mouse.reg" /y >nul 2>&1
reg export "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" "%BACKUP%\bgapps.reg" /y >nul 2>&1
reg export "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" "%BACKUP%\multimedia.reg" /y >nul 2>&1
reg export "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" "%BACKUP%\graphics.reg" /y >nul 2>&1
echo       Backup lagret i: %BACKUP%

echo [2/9] Slår PÅ Spillmodus ...
reg add "HKCU\Software\Microsoft\GameBar" /v AutoGameModeEnabled /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Software\Microsoft\GameBar" /v AllowAutoGameMode /t REG_DWORD /d 1 /f >nul

echo [3/9] Slår AV opptak i bakgrunnen (Game DVR) ...
reg add "HKCU\System\GameConfigStore" /v GameDVR_Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\GameDVR" /v AppCaptureEnabled /t REG_DWORD /d 0 /f >nul

echo [4/9] Gir spill høyere prioritet hos prosessor og grafikk ...
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile" /v SystemResponsiveness /t REG_DWORD /d 10 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "GPU Priority" /t REG_DWORD /d 8 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v Priority /t REG_DWORD /d 6 /f >nul
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games" /v "Scheduling Category" /t REG_SZ /d High /f >nul

echo [5/9] Slår på maskinvareakselerert GPU-planlegging (hvis støttet) ...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers" /v HwSchMode /t REG_DWORD /d 2 /f >nul

echo [6/9] Enklere grafikk i Windows (mindre animasjon og gjennomsiktighet) ...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\VisualEffects" /v VisualFXSetting /t REG_DWORD /d 2 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v EnableTransparency /t REG_DWORD /d 0 /f >nul

echo [7/9] Slår av musakselerasjon (mer presist sikte) ...
reg add "HKCU\Control Panel\Mouse" /v MouseSpeed /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold1 /t REG_SZ /d 0 /f >nul
reg add "HKCU\Control Panel\Mouse" /v MouseThreshold2 /t REG_SZ /d 0 /f >nul

echo [8/9] Stopper Microsoft Store-apper fra å kjøre i bakgrunnen ...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /t REG_DWORD /d 1 /f >nul

echo [9/9] Rydder midlertidige filer ...
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >nul 2>&1
del /f /s /q "%SystemRoot%\Temp\*" >nul 2>&1
for /d %%D in ("%SystemRoot%\Temp\*") do rd /s /q "%%D" >nul 2>&1

echo.
echo ==========================================================
echo  FPS BOOST er ferdig!  START PC-EN PÅ NYTT nå.
echo  Tips: kjør valg 2 rett før du starter et spill.
echo ==========================================================
pause
goto meny

:: =========================================================
:lukk_meny
call :lukk
pause
goto meny

:lukk
echo.
echo [Lukk] Lukker programmer som stjeler ytelse i bakgrunnen ...
for %%P in (wallpaper32.exe wallpaper64.exe webwallpaper32.exe OneDrive.exe PhoneExperienceHost.exe Widgets.exe WidgetService.exe msedge.exe) do (
    taskkill /f /im %%P >nul 2>&1 && echo       Lukket %%P
)
echo [Lukk] Ferdig. (Programmene starter igjen neste gang PC-en startes.)
exit /b 0

:: =========================================================
:tilbake
echo.
if not exist "%BACKUP%" (
    echo  Fant ingen backup i %BACKUP%
    echo  Du kan også bruke Systemgjenoppretting til punktet "Ahmad FPS Boost".
    pause
    goto meny
)
echo [Tilbake] Gjenoppretter innstillinger fra backup ...
for %%F in ("%BACKUP%\*.reg") do reg import "%%F" >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications" /v GlobalUserDisabled /f >nul 2>&1
if exist "%BACKUP%\bgapps.reg" reg import "%BACKUP%\bgapps.reg" >nul 2>&1
echo [Tilbake] Ferdig. Start PC-en på nytt.
pause
goto meny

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
echo                  FPS BOOST  ^|  BY AHMAD SULTAN
echo   ==============================================================
echo.
exit /b 0
