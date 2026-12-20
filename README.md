# DevOps PHP + MySQL Lifecycle

End-to-end, local-first DevOps reference project built to coexist safely alongside host Apache2/MySQL and other containers (bound strictly to `127.0.0.1:8088`, `9090`, `9100`).

## Architecture & Highlights
- **Hardened Containerization:** Multi-stage `php:8.3-fpm-alpine` running as non-root `www-data`, fronted by `nginx:1.27-alpine` with security headers.
- **Network Isolation:** MySQL 8.4 lives on an `internal: true` Docker `backend` network—verified unreachable from the `nginx` container.
- **CI/CD & Supply Chain:** GitHub Actions runs PHP syntax lint, a live MySQL service smoke test, Compose validation, Trivy vulnerability scan, Nginx config validation, and pushes immutable `sha-<commit>` images to **GHCR**.
- **Operations & Recovery:** Automated `mysqldump` backup/restore scripts (`scripts/backup-db.sh`, `scripts/restore-db.sh`) and a health-gated deploy/rollback script (`scripts/deploy.sh`).
- **Observability:** Local Prometheus + Node Exporter stack (`monitoring/docker-compose.yml`).
- **IaC Blueprint:** Starter Terraform security group blueprint (`terraform/`).

## Verified Drills & Real Bugs Fixed
1. **CI Nginx Validation Fix:** Standalone `nginx -t` failed with `host not found in upstream "app"`. Resolved without altering production config by passing `--add-host app:127.0.0.1` in CI.
2. **MySQL 8.4 Init Gotcha:** Removed `MYSQL_USER=root` from container env (official image reserves `MYSQL_USER` for non-root users; root is managed via `MYSQL_ROOT_PASSWORD`).
3. **DB Outage & Recovery Drill:**
   - Stopped `devops_mysql` -> `/health.php` returned `HTTP/1.1 503 Service Unavailable` (`{"status":"unhealthy","db":"down"}`).
   - Started `devops_mysql` -> `/health.php` recovered to `HTTP/1.1 200 OK` (`{"status":"healthy","db":"up"}`).
4. **Backup Restore Verification:** Restored `devops_app` cleanly from gzipped `mysqldump` archive using `scripts/restore-db.sh`.
