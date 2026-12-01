FROM python:3.13

ENV PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1

WORKDIR /app

# Lekki PyTorch tylko na CPU (zamiast wielkiego z CUDA)
RUN pip install torch==2.11.0 --index-url https://download.pytorch.org/whl/cpu

# Instalacja pozostałych bibliotek
COPY requirements.docker.txt .
RUN pip install -r requirements.docker.txt

# Kopiowanie kodu backendu do obrazu
COPY . .

EXPOSE 8000

# Jeden worker, ponieważ sesje czatu trzymane są w pamięci RAM (sessionsDict)
CMD ["uvicorn", "main:react", "--host", "0.0.0.0", "--port", "8000"]