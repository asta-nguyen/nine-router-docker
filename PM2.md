# 9router with PM2

This repository can also run `9router` with PM2 instead of Docker.

This setup starts `9router` with `--tray --skip-update` through
`start-9router.sh` to avoid the interactive TUI path in PM2.

## 1. Install

```bash
npm install -g 9router pm2
mkdir -p ./data
cp .env.example .env
```

## 2. Edit `.env`

```bash
INITIAL_PASSWORD='change-this-password'
BASE_URL='http://localhost:20128'
NEXT_PUBLIC_BASE_URL='http://localhost:20128'
DATA_DIR='./data'
```

Optional:

```bash
AUTH_COOKIE_SECURE='true'
REQUIRE_API_KEY='true'
```

## 3. Start with PM2

```bash
cd /path/to/9router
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
0 3 * * * cd /path/to/9router && npm install -g 9router@latest && pm2 restart 9router >> /path/to/9router/update.log 2>&1
```

## Notes

- `DATA_DIR` defaults to `./data` inside the app directory
- `BASE_URL` and `NEXT_PUBLIC_BASE_URL` should match the URL you actually use
- `start-9router.sh` loads `.env` and then runs `9router --tray --skip-update`
- If you run behind HTTPS reverse proxy, also set `AUTH_COOKIE_SECURE=true`
