#!/bin/sh
# Writes .env with random passwords. Refuses to overwrite an existing one,
# because the databases and OpenBao keep using the values they started with.
set -eu
cd "$(dirname "$0")/.."

if [ -e .env ]; then
  echo ".env already exists, leaving it alone" >&2
  exit 1
fi

secret() { od -An -N"$1" -tx1 /dev/urandom | tr -d ' \n'; }

umask 077
cat > .env <<ENV
INGRESS_PORT=8088
TEMPORAL_UI_PORT=8233
BAO_PORT=8200

# Keep these to letters and digits, they end up inside connection URLs.
POSTGRES_PASSWORD=$(secret 24)
POSTGRES_APP_PASSWORD=$(secret 24)
POSTGRES_TEMPORAL_PASSWORD=$(secret 24)
REDIS_PASSWORD=$(secret 24)

BAO_ADMIN_PASSWORD=$(secret 24)
BAO_APPS_PASSWORD=$(secret 24)
# Must stay 32 bytes of hex. Back it up if the secrets matter to you.
BAO_SEAL_KEY=$(secret 32)
ENV
echo "wrote .env"
