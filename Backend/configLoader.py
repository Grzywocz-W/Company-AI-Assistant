import os

KNOWN_KEYS = (
    "MAIN_MODEL", "OLLAMA_URL", "ALLOWED_ADMIN_IP", "ADMIN_PASSWORD",
    "SESSION_LIFESPAN_LIMIT", "SEARXNG_URL", "DOCUMENTS_PATH", "VECTOR_DB_PATH",
    "DB_NAME", "DB_HOST_CUSTOMER", "DB_USER_CUSTOMER", "DB_PASSWORD_CUSTOMER",
    "DB_HOST_ADMIN", "DB_USER_ADMIN", "DB_PASSWORD_ADMIN",
)

def loadConfig(filePath=".env"):
    settingsData = {}
    if os.path.exists(filePath):
        try:
            with open(filePath, "r", encoding="utf-8") as f:
                for line in f:
                    line = line.strip()
                    if line and not line.startswith("#") and "=" in line:
                        key, content = line.split("=", 1)
                        settingsData[key.strip()] = content.strip().strip("'\"")
        except IOError as e:
            print(f"BŁĄD ODCZYTU USTAWIEŃ: {e}")
    # zmienne środowiskowe (Docker) mają pierwszeństwo
    for key in KNOWN_KEYS:
        if key in os.environ:
            settingsData[key] = os.environ[key]
    return settingsData