FROM node:20-slim AS node
FROM oven/bun:1-debian

COPY --from=node /usr/local/bin/node /usr/local/bin/node

WORKDIR /app

COPY package.json bun.lock ./
RUN bun install

COPY . .

# Fetch a known working version instead of the latest locked one
RUN bun run fetch:webblox version-f807b21caba84809

ENV HOST=0.0.0.0
EXPOSE 8080

CMD ["bun", "start"]
