@echo off
cd /d "%~dp0"
echo Przebudowywanie bazy wektorowej RAG z nowych dokumentow...
docker compose exec backend python createVectorDB.py
if errorlevel 1 (
    echo [BLAD] Sprawdz czy aplikacja jest uruchomiona i czy wpisales poprawny Gemini_API_Key w .env.
    pause
    exit /b 1
)
docker compose restart backend
echo.
echo Gotowe! Nowe dokumenty zostaly zaladowane.
pause