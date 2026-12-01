@echo off
cd /d "%~dp0"

echo ==========================================
echo    Uruchamianie Company AI Assistant
echo ==========================================
echo.

REM 1. Sprawdzenie czy Docker Desktop jest wlaczony
docker info >nul 2>&1
if errorlevel 1 (
    echo [BLAD] Docker Desktop nie jest uruchomiony!
    echo Wlacz najpierw Docker Desktop, poczekaj az bedzie gotowy i uruchom skrypt ponownie.
    echo.
    pause
    exit /b 1
)

REM 2. Sprawdzenie czy obrazy sa juz zaladowane
docker image inspect company-ai-backend:1.0 >nul 2>&1
if not errorlevel 1 goto SKIP_LOAD

if not exist "images.tar" (
    echo [BLAD] Brak pliku images.tar w tym folderze!
    echo Upewnij sie, ze plik z obrazami nazywa sie dokladnie images.tar.
    echo.
    pause
    exit /b 1
)

echo [1/3] Ladowanie obrazow z images.tar - pierwszy raz potrwa 1-3 minuty...
docker load -i images.tar
if errorlevel 1 (
    echo [BLAD] Nie udalo sie zaladowac pliku images.tar.
    echo.
    pause
    exit /b 1
)
goto START_COMPOSE

:SKIP_LOAD
echo [1/3] Obrazy sa juz zaladowane w Dockerze - pomijam ladowanie.

:START_COMPOSE
echo.
echo [2/3] Uruchamianie kontenerow...
docker compose up -d
if errorlevel 1 (
    echo [BLAD] Nie udalo sie uruchomic kontenerow. Sprawdz plik .env i docker-compose.yml.
    echo.
    pause
    exit /b 1
)

echo.
echo [3/3] Czekam 5 sekund na gotowosc aplikacji i otwieram przegladarke...
timeout /t 5 /nobreak >nul
start "" "http://localhost:3000"

echo.
echo Gotowe! Aplikacja dziala pod adresem http://localhost:3000
echo Mozesz zamknac to okno - kontenery nadal beda dzialac w tle.
echo Aby po zamknieciu karty wylaczyc dzialajace w tle kontenery, kliknij w STOP_APP.bat
echo.
pause