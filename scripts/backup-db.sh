#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

set -a
[ -f .env ] && source .env
set +a

BACKUP_DIR="$PROJECT_DIR/backups"
mkdir -p "$BACKUP_DIR"

TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
OUT_FILE="$BACKUP_DIR/${DB_NAME:-devops_app}_${TIMESTAMP}.sql.gz"

docker exec -e MYSQL_PWD="${MYSQL_ROOT_PASSWORD}" devops_mysql \
  mysqldump -uroot --single-transaction --routines --triggers "${DB_NAME:-devops_app}" \
  | gzip -9 > "$OUT_FILE"

# Keep last 7 backups locally
ls -1t "$BACKUP_DIR"/*.sql.gz 2>/dev/null | tail -n +8 | xargs -r rm -f

echo "Backup created: $OUT_FILE"
