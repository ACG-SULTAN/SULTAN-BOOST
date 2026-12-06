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
title AHMAD SULTAN - WiFi Boost
setlocal
color 0A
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
echo   1 - Full WiFi-boost (anbefalt)
echo       Tømmer DNS, fornyer IP, raskere DNS, tilbakestiller nettverk
echo.
echo   2 - Rask fiks (tøm DNS + forny IP) - ingen omstart nødvendig
echo.
echo   3 - Bytt til rask DNS (Cloudflare 1.1.1.1 + Google 8.8.8.8)
echo.
echo   4 - Sett DNS tilbake til automatisk (standard)
echo.
echo   5 - Test hastighet/ping
echo.
echo   0 - Avslutt
echo.
set "valg="
set /p valg="Skriv et tall og trykk Enter: "

if "%valg%"=="1" goto full
if "%valg%"=="2" goto rask_meny
if "%valg%"=="3" goto dns_meny
if "%valg%"=="4" goto dns_auto
if "%valg%"=="5" goto test_meny
if "%valg%"=="0" exit /b 0
goto meny

:full
call :test
call :rask
call :dns
call :reset
call :test
echo.
echo ==========================================================
echo  Ferdig! START PC-EN PÅ NYTT for at alt skal virke.
echo ==========================================================
pause
goto meny

:rask_meny
call :rask
call :test
pause
goto meny

:dns_meny
call :dns
call :test
pause
goto meny

:test_meny
call :test
pause
goto meny

:: ---------------------------------------------------------
:rask
echo.
echo [Fiks] Tømmer DNS-mellomlager ...
ipconfig /flushdns >nul
echo [Fiks] Fornyer IP-adresse (nettet blir borte noen sekunder) ...
ipconfig /release >nul 2>&1
ipconfig /renew >nul 2>&1
echo [Fiks] Ferdig.
exit /b 0

:: ---------------------------------------------------------
:dns
echo.
echo [DNS] Setter rask DNS på aktiv nettverkskort ...
powershell -NoProfile -Command "Get-NetAdapter -Physical | Where-Object Status -eq 'Up' | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ServerAddresses ('1.1.1.1','8.8.8.8'); Write-Host ('   ' + $_.Name + ': 1.1.1.1 og 8.8.8.8') }"
ipconfig /flushdns >nul
exit /b 0

:dns_auto
echo.
echo [DNS] Setter DNS tilbake til automatisk ...
powershell -NoProfile -Command "Get-NetAdapter -Physical | ForEach-Object { Set-DnsClientServerAddress -InterfaceIndex $_.ifIndex -ResetServerAddresses }"
ipconfig /flushdns >nul
echo [DNS] Ferdig.
pause
goto meny

:: ---------------------------------------------------------
:reset
echo.
echo [Reset] Tilbakestiller Winsock og TCP/IP ...
netsh winsock reset >nul
netsh int ip reset >nul 2>&1
echo [Reset] Setter TCP auto-tuning til normal ...
netsh int tcp set global autotuninglevel=normal >nul 2>&1
echo [Reset] Ferdig (krever omstart).
exit /b 0

:: ---------------------------------------------------------
:test
echo.
echo [Test] Måler ping til 1.1.1.1 ...
ping -n 5 1.1.1.1 | findstr /i "Gjennomsnitt Average tapt lost"
echo [Test] Måler ping til google.com ...
ping -n 5 google.com | findstr /i "Gjennomsnitt Average tapt lost"
exit /b 0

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
echo                  WIFI BOOST  ^|  BY AHMAD SULTAN
echo   ==============================================================
echo.
exit /b 0
