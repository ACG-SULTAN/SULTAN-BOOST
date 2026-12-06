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
title AHMAD SULTAN - PC-opprydding og reparasjon
setlocal
color 0B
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

set "MPCMD=%ProgramFiles%\Windows Defender\MpCmdRun.exe"

:meny
cls
call :banner
echo   1 - Full opprydding (anbefalt)
echo       Virusskanning + reparere Windows + slette temp-filer
echo.
echo   2 - Bare virusskanning (full skanning)
echo.
echo   3 - Bare slette midlertidige filer
echo.
echo   4 - Bare reparere Windows-filer (DISM + SFC)
echo.
echo   5 - Tilbakestill PC-en til fabrikkinnstillinger
echo       (åpner Windows sitt eget vindu, du velger selv)
echo.
echo   0 - Avslutt
echo.
set "valg="
set /p valg="Skriv et tall og trykk Enter: "

if "%valg%"=="1" goto full
if "%valg%"=="2" goto virus_meny
if "%valg%"=="3" goto temp_meny
if "%valg%"=="4" goto reparer_meny
if "%valg%"=="5" goto tilbakestill
if "%valg%"=="0" exit /b 0
goto meny

:full
call :virus
call :reparer
call :temp
goto ferdig

:virus_meny
call :virus
goto ferdig

:temp_meny
call :temp
goto ferdig

:reparer_meny
call :reparer
goto ferdig

:: ---------------------------------------------------------
:virus
echo.
echo [Virus] Oppdaterer Windows Defender ...
"%MPCMD%" -SignatureUpdate
echo.
echo [Virus] Starter FULL skanning. Dette kan ta 30-90 minutter.
echo         Funnede trusler fjernes/settes i karantene automatisk.
"%MPCMD%" -Scan -ScanType 2
echo.
echo [Virus] Ferdig. Resultat finner du i Windows Sikkerhet ^> Beskyttelseslogg.
exit /b 0

:: ---------------------------------------------------------
:reparer
echo.
echo [Reparer] DISM reparerer Windows-bildet (5-15 min) ...
DISM /Online /Cleanup-Image /RestoreHealth
echo.
echo [Reparer] SFC sjekker og retter systemfiler (5-15 min) ...
sfc /scannow
exit /b 0

:: ---------------------------------------------------------
:temp
echo.
echo [Temp] Sletter midlertidige filer for brukeren ...
del /f /s /q "%TEMP%\*" >nul 2>&1
for /d %%D in ("%TEMP%\*") do rd /s /q "%%D" >nul 2>&1
echo [Temp] Sletter midlertidige filer for Windows ...
del /f /s /q "%SystemRoot%\Temp\*" >nul 2>&1
for /d %%D in ("%SystemRoot%\Temp\*") do rd /s /q "%%D" >nul 2>&1
echo [Temp] Tømmer papirkurven ...
powershell -NoProfile -Command "Clear-RecycleBin -Force -ErrorAction SilentlyContinue"
echo [Temp] Ferdig. (Filer som er i bruk akkurat nå blir hoppet over - det er normalt.)
exit /b 0

:: ---------------------------------------------------------
:tilbakestill
echo.
echo  ADVARSEL: Tilbakestilling kan slette ALLE apper og filer.
echo  Ta backup av bilder, dokumenter og annet viktig FØRST.
echo.
echo  Windows-vinduet som åpnes lar deg velge:
echo    - "Behold filene mine"  (fjerner apper og innstillinger)
echo    - "Fjern alt"           (sletter alt, som en ny PC)
echo.
set "svar="
set /p svar="Skriv JA for å åpne tilbakestillingsvinduet: "
if /i not "%svar%"=="JA" goto meny
systemreset -factoryreset
goto meny

:: ---------------------------------------------------------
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
echo            PC-OPPRYDDING OG REPARASJON  ^|  BY AHMAD SULTAN
echo   ==============================================================
echo.
exit /b 0

:ferdig
echo.
echo ==========================================================
echo  Ferdig! Start PC-en på nytt for best resultat.
echo ==========================================================
pause
goto meny
