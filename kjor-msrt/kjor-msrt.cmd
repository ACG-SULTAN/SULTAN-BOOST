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
setlocal
title Windows - verktoy for fjerning av skadelig programvare (MSRT)

set "MRT=%SystemRoot%\System32\mrt.exe"

echo ============================================================
echo   Windows - verktoy for fjerning av skadelig programvare
echo ============================================================
echo.

REM --- Sjekk at den offisielle fila finnes i System32 ---
if not exist "%MRT%" (
    echo [FEIL] Fant ikke mrt.exe i %SystemRoot%\System32.
    echo        Kjor Windows Update for a gjenopprette verktoyet.
    echo.
    pause
    exit /b 1
)

REM --- Advar hvis vi ikke har administratorrettigheter ---
net session >nul 2>&1
if errorlevel 1 (
    echo [MERK] Du kjorer uten administratorrettigheter.
    echo        For en full, grundig skanning: lukk vinduet, hoyreklikk
    echo        fila og velg "Kjor som administrator".
    echo.
)

echo Verktoy funnet: %MRT%
echo.
echo   [1] Apne grensesnittet - velg skanning selv
echo   [2] Hurtigskanning i bakgrunnen (stille)
echo   [3] Fullstendig skanning i bakgrunnen (tar lengre tid)
echo   [4] Vis loggen fra forrige skanning
echo   [0] Avslutt
echo.

set /p "valg=Tast et tall og trykk Enter: "

if "%valg%"=="1" (
    start "" "%MRT%"
    goto slutt
)
if "%valg%"=="2" (
    echo.
    echo Kjorer hurtigskanning...
    "%MRT%" /Q
    goto ferdig
)
if "%valg%"=="3" (
    echo.
    echo Kjorer fullstendig skanning. Dette kan ta en god stund...
    "%MRT%" /F /Q
    goto ferdig
)
if "%valg%"=="4" (
    if exist "%SystemRoot%\debug\mrt.log" (
        notepad "%SystemRoot%\debug\mrt.log"
    ) else (
        echo Fant ingen logg enna - verktoyet har ikke kjort pa denne maskinen.
    )
    goto slutt
)
if "%valg%"=="0" goto slutt

echo Ugyldig valg.

:ferdig
echo.
echo Skanning fullfort. Loggen ligger i:
echo   %SystemRoot%\debug\mrt.log
echo.

:slutt
pause
endlocal
