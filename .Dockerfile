# Build depuis le dossier Yolo/ :
#   docker build -f server/.Dockerfile -t platevision-yolo .
#   docker run -p 5000:5000 platevision-yolo

FROM python:3.11-slim

# Dépendances système pour OpenCV et EasyOCR
RUN apt-get update && apt-get install -y --no-install-recommends \
    libgl1 libglib2.0-0 libsm6 libxrender1 libxext6 \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Dépendances Python
COPY server/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Code serveur + modèle + client
COPY server/app.py .
COPY model/best.pt ./model/best.pt
COPY client/ ./client/

EXPOSE 5000
CMD ["python", "app.py"]