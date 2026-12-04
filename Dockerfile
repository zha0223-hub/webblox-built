FROM oven/bun:1-debian

# Install Node.js 20 (required by scripts/fetch-webblox.mjs)
RUN apt-get update && apt-get install -y curl && \
    curl -fsSL https://nodesource.com | bash - && \
    apt-get install -y nodejs && \
    rm -rf /var/lib/apt/lists/*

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
