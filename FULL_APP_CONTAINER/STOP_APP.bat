@echo off
cd /d "%~dp0"
echo Zatrzymywanie Company AI Assistant...
docker compose down
echo.
echo Zatrzymano.
pause