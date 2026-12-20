#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

HEALTH_URL="http://127.0.0.1:8088/health.php"
PREV_IMAGE="$(docker inspect -f '{{.Image}}' devops_php_fpm 2>/dev/null || true)"

echo "Starting safe deploy..."
docker compose up -d --build --no-deps app nginx

ATTEMPTS=12
SLEEP_SEC=3
HEALTHY=0

for i in $(seq 1 "$ATTEMPTS"); do
  if curl -fsS "$HEALTH_URL" | grep -q '"status":"healthy"'; then
    HEALTHY=1
    break
  fi
  echo "Waiting for health check ($i/$ATTEMPTS)..."
  sleep "$SLEEP_SEC"
done

if [ "$HEALTHY" -eq 1 ]; then
  echo "Deploy healthy!"
  exit 0
fi

echo "Health check failed! Attempting rollback..."
if [ -n "$PREV_IMAGE" ]; then
  docker tag "$PREV_IMAGE" "devops-php-lifecycle-app:rollback" || true
  docker compose up -d --no-deps app nginx
fi
exit 1
