
FROM node:18-slim AS scraper


ENV PUPPETEER_SKIP_CHROMIUM_DOWNLOAD=true


RUN apt-get update && apt-get install -y \
    chromium \
    fonts-liberation \
    libasound2 \
    libatk-bridge2.0-0 \
    libatk1.0-0 \
    libcups2 \
    libdrm2 \
    libgbm1 \
    libnss3 \
    libxcomposite1 \
    libxdamage1 \
    libxrandr2 \
    xdg-utils \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY scraper/package.json .
RUN npm install

COPY scraper/scrape.js .


RUN mkdir /output

ARG SCRAPE_URL
ENV SCRAPE_URL=${SCRAPE_URL}

RUN node scrape.js



FROM python:3.10-slim

WORKDIR /app

COPY server/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY server/server.py .
COPY --from=scraper /output/scraped_data.json .

EXPOSE 5000

CMD ["python", "server.py"]
