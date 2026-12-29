#!/bin/sh
# Runs once, on the first start with an empty volume.
# The main database (POSTGRES_DB) is created by the postgres image itself;
# this script adds the database for integration tests.
set -eu

psql -v ON_ERROR_STOP=1 --username "$POSTGRES_USER" --dbname postgres \
  -v db="$POSTGRES_TEST_DB" <<'SQL'
SELECT format('CREATE DATABASE %I', :'db')
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = :'db')\gexec
SQL
