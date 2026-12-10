#!/usr/bin/env bash
# Starts the system under test's back end: the services in compose.yaml, then the API from
# ../api, built, migrated, with the test partition and the test people's roles, working jobs.
# Playwright runs this as a web server and stops it with SIGTERM at the end: the API stops
# first, then the services are removed with their data, unless KEEP_STACK is set.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
api="$here/../api"
compose=(docker compose -f "$here/compose.yaml")

node "$here/scripts/realm.ts"
"${compose[@]}" up -d --wait

export PORT=8300
export WEB_ORIGIN=http://localhost:3300
# A system test is also a contract test: every answer is checked against the contract.
export VALIDATE_RESPONSES=true
export DATABASE_URL=postgres://phenomena:phenomena@localhost:5532/phenomena_atlas
export AUTH_ISSUER=http://localhost:8290/realms/phenomena-atlas
export AUTH_AUDIENCE=phenomena-atlas-api
export AUTH_JWKS_URL=$AUTH_ISSUER/protocol/openid-connect/certs
export JOB_WORKERS=true
export KEYCLOAK_TOKEN_URL=$AUTH_ISSUER/protocol/openid-connect/token
export KEYCLOAK_ADMIN_URL=http://localhost:8290/admin/realms/phenomena-atlas
export KEYCLOAK_ADMIN_CLIENT_ID=phenomena-atlas-account-admin
export KEYCLOAK_ADMIN_CLIENT_SECRET=dev-only-account-admin-secret
export SMTP_HOST=localhost SMTP_PORT=1225 SMTP_SSL=false SMTP_STARTTLS=false SMTP_USER= SMTP_PASSWORD=
export SMTP_FROM=no-reply@phenomena-atlas.local SMTP_FROM_NAME="Phenomena Atlas"
export UNSUBSCRIBE_TOKEN_SECRET=system-tests-only-unsubscribe-token-secret

cd "$api"
bun run build
node dist/migrate.js
regions=$("${compose[@]}" exec -T database psql -U phenomena -d phenomena_atlas -tAc "SELECT count(*) FROM partition_version")
if [ "$regions" = "0" ]; then
  "${compose[@]}" exec -T database psql -U phenomena -d phenomena_atlas -v ON_ERROR_STOP=1 -q < "$here/scripts/seed.sql"
fi
node dist/set-role.js 00000000-0000-4000-8000-0000000000a1 admin
node dist/set-role.js 00000000-0000-4000-8000-0000000000a2 analyst
node dist/main.js &
api_pid=$!
stop() {
  kill -TERM "$api_pid" 2>/dev/null || true
  wait "$api_pid" || true
  if [ -z "${KEEP_STACK:-}" ]; then
    "${compose[@]}" down --volumes --timeout 5
  fi
}
trap stop TERM INT
wait "$api_pid"
