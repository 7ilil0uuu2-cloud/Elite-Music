FROM node:24-bookworm-slim

RUN apt-get update && apt-get install -y unzip ffmpeg ca-certificates

WORKDIR /app

COPY *.zip /tmp/

RUN unzip -q /tmp/*.zip && npm ci --omit=dev

CMD ["node", "index.js"]
