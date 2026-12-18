#!/bin/sh
# Runs once, when the data volume is empty. Gives the apps and Temporal their
# own login and databases.
set -eu

psql -v ON_ERROR_STOP=1 -U postgres \
  -v app_pw="$POSTGRES_APP_PASSWORD" \
  -v temporal_pw="$POSTGRES_TEMPORAL_PASSWORD" <<'SQL'
CREATE ROLE app LOGIN PASSWORD :'app_pw';
CREATE DATABASE app OWNER app;

CREATE ROLE temporal LOGIN PASSWORD :'temporal_pw';
CREATE DATABASE temporal OWNER temporal;
CREATE DATABASE temporal_visibility OWNER temporal;
SQL
