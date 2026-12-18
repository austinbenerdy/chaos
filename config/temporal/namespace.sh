#!/bin/sh
# Safe to run on every start.
set -eu
rm -f /tmp/done

# The port opens slightly before the server accepts requests, hence the retries.
until temporal operator namespace describe -n default >/dev/null 2>&1 \
   || temporal operator namespace create -n default --retention 72h; do
  sleep 2
done

touch /tmp/done
exec sleep infinity
