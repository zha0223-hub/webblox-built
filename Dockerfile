FROM node:20-slim AS node
FROM oven/bun:1-debian

# Copy Node.js binary directly from the official Node image
COPY --from=node /usr/local/bin/node /usr/local/bin/node

WORKDIR /app

# Install dependencies
COPY package.json bun.lock ./
RUN bun install

# Copy the rest of the repository
COPY . .

# Download the ~255 MB Roblox engine files during the build
RUN bun run fetch:webblox

# Render automatically routes traffic to the PORT environment variable
ENV HOST=0.0.0.0
EXPOSE 8080

CMD ["bun", "start"]
