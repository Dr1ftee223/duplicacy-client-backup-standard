# Duplicacy runbook

Local MinIO console: http://localhost:9301

Configure:

cp .env.example .env
cp minio.env.example minio.env

Run:

docker compose -f docker-compose.minio.yml up -d
docker compose -f docker-compose.minio.yml run --rm duplicacy ./scripts/init-repo.sh
docker compose -f docker-compose.minio.yml run --rm duplicacy ./scripts/backup.sh
docker compose -f docker-compose.minio.yml run --rm duplicacy ./scripts/list.sh
docker compose -f docker-compose.minio.yml run --rm duplicacy ./scripts/check.sh
docker compose -f docker-compose.minio.yml run --rm duplicacy ./scripts/cat-path.sh etc/hostname
