#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: $0 <path-to-backup.sql.gz>"
  exit 1
fi

BACKUP_FILE="$1"
[ -f "$BACKUP_FILE" ] || { echo "File not found: $BACKUP_FILE"; exit 1; }

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

set -a
[ -f .env ] && source .env
set +a

gunzip -c "$BACKUP_FILE" | docker exec -i -e MYSQL_PWD="${MYSQL_ROOT_PASSWORD}" devops_mysql \
  mysql -uroot "${DB_NAME:-devops_app}"

echo "Restore completed from: $BACKUP_FILE"
