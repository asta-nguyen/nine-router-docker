# 9router with PM2

This repository can also run `9router` with PM2 instead of Docker.

## 1. Install

```bash
npm install -g 9router pm2
mkdir -p /9router/data
cp .env.example .env
```

## 2. Edit `.env`

```bash
INITIAL_PASSWORD='change-this-password'
BASE_URL='http://localhost:20128'
NEXT_PUBLIC_BASE_URL='http://localhost:20128'
DATA_DIR='/9router/data'
```

Optional:

```bash
AUTH_COOKIE_SECURE='true'
REQUIRE_API_KEY='true'
```

## 3. Start with PM2

```bash
cd /9router
pm2 start ecosystem.config.cjs
pm2 save
```

Dashboard:

```text
http://localhost:20128/dashboard
```

API:

```text
http://localhost:20128/v1
```

## 4. Useful commands

```bash
pm2 logs 9router
pm2 restart 9router
pm2 stop 9router
pm2 delete 9router
pm2 startup
```

## 5. Auto-update with cron

Open crontab:

```bash
crontab -e
```

Add this line to update every day at 3 AM:

```bash
0 3 * * * npm install -g 9router@latest && pm2 restart 9router >> /9router/update.log 2>&1
```

## Notes

- `DATA_DIR` is persisted to `/9router/data`
- `BASE_URL` and `NEXT_PUBLIC_BASE_URL` should match the URL you actually use
- `start-9router.sh` loads `.env` before starting `9router`
- If you run behind HTTPS reverse proxy, also set `AUTH_COOKIE_SECURE=true`
