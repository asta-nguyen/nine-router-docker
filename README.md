# 9router

Self-hosted AI router/proxy with web dashboard. Routes requests to multiple AI providers (OpenAI, Claude, etc.) through a unified API endpoint.

- **Dashboard**: `http://<IP>:20128/dashboard`
- **API**: `http://<IP>:20128/v1`
- **Docker Hub**: [nqdev/9router](https://hub.docker.com/r/nqdev/9router)

## Quick Start

```bash
# Create project directory
mkdir -p /opt/9router && cd /opt/9router
```

Create `.env`:

```bash
INITIAL_PASSWORD=mypassword123
BASE_URL=http://localhost:20128
NEXT_PUBLIC_BASE_URL=http://localhost:20128
```

Create `docker-compose.yml`:

```yaml
version: "3.8"

services:
  9router:
    image: nqdev/9router:latest
    container_name: 9router
    restart: unless-stopped
    mem_limit: 1g
    ports:
      - "20128:20128"
    environment:
      - INITIAL_PASSWORD=${INITIAL_PASSWORD}
      - BASE_URL=${BASE_URL}
      - NEXT_PUBLIC_BASE_URL=${NEXT_PUBLIC_BASE_URL}
    volumes:
      - ./data-home:/app/data-home
      - ./data:/app/data
      - /etc/timezone:/etc/timezone:ro
      - /etc/localtime:/etc/localtime:ro
```

Start:

```bash
docker compose up -d --build --force-recreate --remove-orphans
```

## Management Commands

```bash
# View logs
docker logs -f 9router

# Restart
docker restart 9router

# Stop
docker stop 9router

# Stop and remove container (keep volumes)
docker compose down --remove-orphans

# Stop and remove everything including volumes (loss of data)
docker compose down --volumes --remove-orphans
```

## Auto-Update

```bash
sudo crontab -e
```

Add (daily at 3 AM):

```
0 3 * * * cd /opt/9router && docker compose pull && docker compose up -d --force-recreate --remove-orphans >> /opt/9router/update.log 2>&1
```

Or pin a specific version in `docker-compose.yml`:

```yaml
image: nqdev/9router:0.3.69
```

## PM2 Alternative

If you prefer not to use Docker, this repo also includes a PM2 config for the
global `9router` package.

Install and run:

```bash
npm install -g 9router pm2
mkdir -p ./data
cp .env.example .env
pm2 start ecosystem.config.cjs
pm2 save
```

See [PM2.md](/9router/PM2.md) for details.

Auto-update example for PM2/global install:

```bash
0 3 * * * cd /path/to/9router && npm install -g 9router@latest && pm2 restart 9router >> /path/to/9router/update.log 2>&1
```
