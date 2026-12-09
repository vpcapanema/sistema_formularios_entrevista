#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
expected_sha=${1:-}
git fetch origin main
if [[ -n $expected_sha && $(git rev-parse origin/main) != "$expected_sha" ]]; then
    echo "O commit solicitado nao coincide com origin/main." >&2
    exit 1
fi
git merge --ff-only origin/main
if [[ $(git rev-parse HEAD) != $(git rev-parse origin/main) ]]; then
    echo "O checkout da VM diverge de origin/main." >&2
    exit 1
fi
docker compose -f docker-compose.aws.yml up -d --build --wait --wait-timeout 120
curl -fsS http://127.0.0.1:8099/health
printf '\nFormulario implantado no commit %s\n' "$(git rev-parse HEAD)"
