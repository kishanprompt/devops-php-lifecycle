# DevOps PHP + MySQL Lifecycle

End-to-end local-first DevOps reference project (safe alongside host Apache2/MySQL and existing Docker ports):

- **App & Healthcheck:** PHP-FPM (`app/health.php` verifies DB connectivity) + Nginx (`127.0.0.1:8088`) + isolated internal `backend` network for MySQL 8.4.
- **CI:** `.github/workflows/ci.yml` (PHP lint, MySQL service smoke test, Compose validation, Docker build, Trivy scan, Nginx config test).
- **Backup, Restore & Deploy:** `scripts/backup-db.sh`, `scripts/restore-db.sh`, `scripts/deploy.sh` (health-gated deploy + rollback hook).
- **Monitoring:** Prometheus + Node Exporter (`127.0.0.1:9090`, `127.0.0.1:9100`).
- **IaC Blueprint:** `terraform/` (`ap-south-1` security group blueprint).
