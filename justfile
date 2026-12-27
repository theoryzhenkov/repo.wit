default:
    @just --list

# Create .env and approve .envrc, after cloning
setup:
    [ -f .env ] || cp .env.example .env
    direnv allow .
    direnv exec . bun install --frozen-lockfile

# Build the packages, typecheck and test, against a scratch Postgres
check:
    #!/usr/bin/env bash
    set -euo pipefail
    bun install --frozen-lockfile
    bun run --cwd packages/client build
    bun run --cwd packages/astro build
    bun run typecheck
    # Use a running scratch Postgres, or start one for this run.
    if ! pg_isready --quiet --host localhost --port 5433; then
        app/scripts/dev-db.sh start
        trap 'app/scripts/dev-db.sh stop' EXIT
    fi
    DATABASE_URL="$(app/scripts/dev-db.sh url)" bun test
