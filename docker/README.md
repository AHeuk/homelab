# Docker apps

One folder per app, each with a `docker-compose.yml` and a `.env.example`.

## Keeping secrets out of Git

1. Compose files read secrets from variables, like `${DB_PASSWORD}`.
2. The real values go in a `.env` file **on the server only**. `.gitignore` blocks it from being uploaded.
3. A `.env.example` with fake values is committed, so you know which variables to fill in.

```bash
cp .env.example .env   # then edit .env with real values
docker compose up -d
```

## Planned apps

- [ ] Uptime Kuma: monitoring
- [ ] Vaultwarden: password manager
- [ ] Jellyfin: media server
- [ ] Immich: photo backup
- [ ] Paperless-ngx: document scanning
