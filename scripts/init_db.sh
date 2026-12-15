#!/usr/bin/env bash
# Run in the development Toolbox after starting PostgreSQL on the host.
# Usage: bash scripts/init_db.sh (requires curl, unzip, sha256sum and psql).
# Override PGHOST, PGPORT, PGUSER or PGDATABASE if needed. Use ~/.pgpass or
# enter the Compose password when prompted. This script does not source .env.
set -euo pipefail

version=v1.0.71
sha256=f1f42b7939b8b353eed4d2cadd05a28b5609cf90dcd7607847744f89e69b04dc
url="https://github.com/lerocha/netflixdb/releases/download/$version/netflixdb-postgres.zip"
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cache="$root/data/netflixdb"
archive="$cache/netflixdb-postgres.zip"

for tool in curl sha256sum unzip psql; do
    command -v "$tool" >/dev/null || { echo "Missing command: $tool" >&2; exit 1; }
done

mkdir -p "$cache"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

verify_zip() {
    printf '%s  %s\n' "$sha256" "$1" | sha256sum --check --status
}

if [[ ! -f "$archive" ]]; then
    echo "Downloading NetflixDB $version..."
    curl --fail --location --retry 3 --connect-timeout 15 --output "$work/data.zip" "$url"
    verify_zip "$work/data.zip" || { echo "Download failed SHA-256 verification." >&2; exit 1; }
    mv "$work/data.zip" "$archive"
fi
if ! verify_zip "$archive"; then
    echo "Wrong SHA-256 for $archive. Move it aside and retry." >&2
    exit 1
fi
unzip -p "$archive" netflixdb-postgres.sql > "$work/data.sql"
test -s "$work/data.sql"

# Keep the import and verification in one transaction. Never drop existing tables.
cat > "$work/init.sql" <<'SQL'
SET LOCAL search_path = public;
SET LOCAL TIME ZONE 'UTC';
SELECT count(*) = 0 AS fresh, count(*) = 4 AS complete
FROM pg_class
WHERE relnamespace = 'public'::regnamespace
  AND relname IN ('movie', 'tv_show', 'season', 'view_summary')
\gset

\if :fresh
    \echo Loading the four NetflixDB tables...
    \ir data.sql
\elif :complete
    \echo Tables already exist. Skipping import and checking row counts.
\else
    DO $$ BEGIN RAISE EXCEPTION 'Incomplete NetflixDB schema. Use a clean database.'; END $$;
\endif

DO $$
DECLARE
    totals bigint[] := ARRAY[
        (SELECT count(*) FROM movie),
        (SELECT count(*) FROM tv_show),
        (SELECT count(*) FROM season),
        (SELECT count(*) FROM view_summary)
    ];
BEGIN
    IF totals <> ARRAY[12226, 4875, 8900, 38785]::bigint[] THEN
        RAISE EXCEPTION 'Unexpected counts (movie, tv_show, season, view_summary): %', totals;
    END IF;
END $$;
CREATE EXTENSION IF NOT EXISTS vector;
SQL

psql -X --quiet --set=ON_ERROR_STOP=1 --single-transaction \
    --host="${PGHOST:-127.0.0.1}" --port="${PGPORT:-5432}" \
    --username="${PGUSER:-postgres}" --dbname="${PGDATABASE:-netflixdb}" \
    --file="$work/init.sql"
echo "Verified movie=12226 tv_show=4875 season=8900 view_summary=38785 and vector."
