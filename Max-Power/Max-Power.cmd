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
title AHMAD SULTAN - MAX POWER
setlocal
color 0C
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

:meny
cls
call :banner
echo   1 - MAX POWER  (maksimal ytelse for spill)
echo.
echo   2 - Sett tilbake til normal (Balansert)
echo.
echo   3 - Vis hvilken strømplan som er aktiv nå
echo.
echo   0 - Avslutt
echo.
set "valg="
set /p valg="Skriv et tall og trykk Enter: "

if "%valg%"=="1" goto maxpower
if "%valg%"=="2" goto normal
if "%valg%"=="3" goto vis
if "%valg%"=="0" exit /b 0
goto meny

:: ---------------------------------------------------------
:maxpower
echo.
echo [1/6] Prøver å aktivere "Ultimate Performance"-strømplanen ...
set "ULT="
for /f "tokens=4" %%G in ('powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61 2^>nul') do set "ULT=%%G"
if defined ULT (
    powercfg -setactive %ULT% >nul 2>&1
    if errorlevel 1 (
        echo       Ultimate Performance støttes ikke her - bruker gjeldende plan.
    ) else (
        echo       Ultimate Performance er aktivert.
    )
) else (
    powercfg -setactive 8c5e7fda-e8bf-4a96-9a85-a6e23a8c635c >nul 2>&1
    if errorlevel 1 (
        echo       Egen strømplan støttes ikke på denne PC-en - bruker gjeldende plan.
    ) else (
        echo       Høy ytelse er aktivert.
    )
)

echo [2/6] Setter strømmodus til "Beste ytelse" ...
powercfg /overlaysetactive ded574b5-45a0-4f42-8737-46345c09c238 >nul 2>&1

echo [3/6] Prosessoren alltid på 100 %% ved lader ...
powercfg /setacvalueindex scheme_current sub_processor PROCTHROTTLEMIN 100 >nul 2>&1
powercfg /setacvalueindex scheme_current sub_processor PROCTHROTTLEMAX 100 >nul 2>&1
powercfg /setacvalueindex scheme_current sub_processor PERFBOOSTMODE 2 >nul 2>&1

echo [4/6] Slår av strømsparing på USB og PCI Express ...
powercfg /setacvalueindex scheme_current 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 0 >nul 2>&1
powercfg /setacvalueindex scheme_current sub_pciexpress ASPM 0 >nul 2>&1

echo [5/6] Disken og PC-en sovner ikke ved lader ...
powercfg /change disk-timeout-ac 0 >nul 2>&1
powercfg /change standby-timeout-ac 0 >nul 2>&1

echo [6/6] Lagrer innstillingene ...
powercfg /setactive scheme_current >nul 2>&1

echo.
echo ==========================================================
echo  MAX POWER er på! Ha laderen i for full effekt.
echo  PC-en blir varmere og batteriet går fortere tomt.
echo ==========================================================
pause
goto meny

:: ---------------------------------------------------------
:normal
echo.
echo [Normal] Setter Balansert strømplan ...
powercfg -setactive 381b4222-f694-41f0-9685-ff5bb260df2e >nul 2>&1
powercfg /overlaysetactive 00000000-0000-0000-0000-000000000000 >nul 2>&1
powercfg /setacvalueindex scheme_current sub_processor PROCTHROTTLEMIN 5 >nul 2>&1
powercfg /setacvalueindex scheme_current sub_processor PROCTHROTTLEMAX 100 >nul 2>&1
powercfg /setacvalueindex scheme_current 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226 1 >nul 2>&1
powercfg /setacvalueindex scheme_current sub_pciexpress ASPM 1 >nul 2>&1
powercfg /change disk-timeout-ac 20 >nul 2>&1
powercfg /change standby-timeout-ac 30 >nul 2>&1
powercfg /setactive scheme_current >nul 2>&1
echo [Normal] Ferdig - PC-en er tilbake på vanlige innstillinger.
pause
goto meny

:: ---------------------------------------------------------
:vis
echo.
powercfg /getactivescheme
echo.
pause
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
echo                  MAX POWER  ^|  BY AHMAD SULTAN
echo   ==============================================================
echo.
exit /b 0
