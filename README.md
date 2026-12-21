# Hydra

Local development stack: Go, Python and PHP services behind nginx, with Postgres,
Redis, Temporal and OpenBao.

## Start it

    ./scripts/gen-env.sh          # once, writes random passwords to .env
    docker compose up -d --build  # or: podman-compose up -d --build

| What | Where |
| --- | --- |
| Go app | http://localhost:8088/go/ |
| Python app | http://localhost:8088/python/ |
| PHP API | http://localhost:8088/php/ |
| Temporal UI | http://localhost:8233 |
| OpenBao | http://localhost:8200 (userpass, `admin`, `BAO_ADMIN_PASSWORD` from `.env`) |

nginx strips the prefix, so `/go/users` reaches the Go app as `/users`. Change the
ports in `.env`.

The ingress lives in `nginx/`. The routes are in `nginx/default.conf.template` and
get baked into the image, so rebuild after editing them:

    docker compose up -d --build nginx

## Wiring

Each app gets `DATABASE_URL`, `REDIS_URL`, `TEMPORAL_ADDRESS`, `TEMPORAL_NAMESPACE`,
`BAO_ADDR`, `BAO_USERNAME` and `BAO_PASSWORD`.

The apps log in to OpenBao with userpass and can read anything under `secret/apps/`.
Vault client libraries work, since OpenBao is a fork of Vault.

## Good to know

- The passwords in `.env` are set when the volumes are first created. Editing them
  later does not change them inside Postgres or OpenBao.
- `BAO_SEAL_KEY` unseals OpenBao. Lose it and the stored secrets can't be recovered.
- `docker compose down` keeps your data. `down -v` deletes it.
- This is for development. There is no TLS, the Temporal UI has no login, and the
  seal key sits next to the data it protects.
