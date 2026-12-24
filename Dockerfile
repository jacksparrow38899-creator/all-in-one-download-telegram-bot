FROM python:3.12-bookworm

WORKDIR /usr/src/app

RUN apt-get update && apt-get install -y --no-install-recommends \
    aria2 \
    ffmpeg \
    git \
    qbittorrent-nox \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

RUN pip install --no-cache-dir --force-reinstall setuptools==80.9.0

COPY . .

CMD ["bash", "start.sh"]
