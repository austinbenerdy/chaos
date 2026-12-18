#!/bin/sh
# Safe to run on every start.
set -eu
rm -f /tmp/done

schema=/etc/temporal/schema/postgresql/v12

migrate() {
  temporal-sql-tool --db "$1" setup-schema -v 0.0
  temporal-sql-tool --db "$1" update-schema -d "$schema/$2/versioned"
}

migrate temporal temporal
migrate temporal_visibility visibility

touch /tmp/done
exec sleep infinity
