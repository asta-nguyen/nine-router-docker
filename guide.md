## 1. Create deployment directory

```bash
mkdir -p /opt/9router
cd /opt/9router
```

Create 2 files:
- `docker-compose.yml`
- `.env`

***

## 2. Sample `docker-compose.yml`

### Choose one of the two versions below:

#### a) Use standard image `nqdev/9router` (Recommended)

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

#### b) Use fork image `simata/9router:stable`

```yaml
version: "3.8"

services:
  9router:
    image: simata/9router:stable
    container_name: simata9router
    restart: unless-stopped
    mem_limit: 1g
    ports:
      - "20128:20128"
    environment:
      - INITIAL_PASSWORD=simata9router
      - BASE_URL=http://localhost:20128
      - NEXT_PUBLIC_BASE_URL=http://localhost:20128
    volumes:
      - ./data-home:/app/data-home
      - ./data:/app/data
      - /etc/timezone:/etc/timezone:ro
      - /etc/localtime:/etc/localtime:ro
```

***

## 3. Sample `.env` file (if using `nqdev/9router`)

```bash
# /opt/9router/.env

INITIAL_PASSWORD=mypassword123
BASE_URL=http://localhost:20128
NEXT_PUBLIC_BASE_URL=http://localhost:20128
```

Replace `mypassword123` with your actual password.

 [hub.docker](https://hub.docker.com/r/nqdev/9router)

***

## 4. First time startup

```bash
cd /opt/9router
docker compose up -d --build --force-recreate --remove-orphans
```

Then:

- Dashboard: `http://<VPS_IP>:20128/dashboard`
- API: `http://<VPS_IP>:20128/v1`

 [hub.docker](https://hub.docker.com/r/nqdev/9router)

***

## 5. Keep updated to latest version

### Option 1: Use `latest` tag and pull daily

Using `nqdev/9router:latest` will pull the newest version each time.

Create a cron job (runs every night at 3 AM):

```bash
sudo crontab -e
```

Add line:

```bash
0 3 * * * cd /opt/9router && docker compose pull && docker compose up -d --force-recreate --remove-orphans >> /opt/9router/update.log 2>&1
```

Daily:
- Pull latest image
- Restart container
- Persist volumes

 [hub.docker](https://hub.docker.com/r/nqdev/9router)

### Option 2: Pin specific version (Safer)

Replace `latest` with a specific version, for example:

```yaml
image: nqdev/9router:0.3.69
```

To update:

```bash
cd /opt/9router
docker compose pull
docker compose up -d --force-recreate --remove-orphans
```

***

## 6. Quick management commands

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

***

If you wish, I can provide an `install-9router.sh` script to copy to VPS, which automatically creates folders, compose file, .env, and starts the container.
