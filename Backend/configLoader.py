# Backend/configLoader.py
import os

def loadConfig(filePath=".env"):
    settingsData = {}
    if os.path.exists(filePath):
        try:
            with open(filePath, "r", encoding="utf-8") as f:
                for line in f:
                    line = line.strip()
                    if line and not line.startswith("#") and "=" in line:
                        key, value = line.split("=", 1)
                        settingsData[key.strip()] = value.strip().strip("'\"")
        except IOError as e:
            print(f"BŁĄD ODCZYTU USTAWIEŃ: {e}")

    # Wszystko co przekazał Docker z pliku .env ma pierwszeństwo
    for key, value in os.environ.items():
        settingsData[key] = value.strip().strip("'\"")

    return settingsData