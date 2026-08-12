# Duplicacy Client Backup Standard

S3/MinIO backup standard for Linux client servers using Duplicacy CLI.

This package was prepared for IS-23 RES-501 as an S3-native alternative to Restic/Kopia/Duplicati.

## Features

- S3-compatible storage through MinIO/S3 backend.
- Client-side encryption.
- Deduplication.
- Snapshot listing.
- Repository check.
- Restore and single-file read helpers.
- Local MinIO smoke-test compose file.
- Pilot override for `dr1ftee223/dr1ftee`.

## Quick Local Test

Run from WSL:

```bash
cd ~/obsidian/3_key4/repo/duplicacy-client-backup-standard
cp .env.example .env
cp minio.env.example minio.env
docker compose -p duplicacy-res501 -f docker-compose.minio.yml build duplicacy
docker compose -p duplicacy-res501 -f docker-compose.minio.yml up -d minio minio-init
docker compose -p duplicacy-res501 -f docker-compose.minio.yml run --rm duplicacy ./scripts/seed-local-source.sh
docker compose -p duplicacy-res501 -f docker-compose.minio.yml run --rm duplicacy ./scripts/init-repo.sh
docker compose -p duplicacy-res501 -f docker-compose.minio.yml run --rm duplicacy ./scripts/backup.sh
docker compose -p duplicacy-res501 -f docker-compose.minio.yml run --rm duplicacy ./scripts/list.sh
docker compose -p duplicacy-res501 -f docker-compose.minio.yml run --rm duplicacy ./scripts/check.sh
docker compose -p duplicacy-res501 -f docker-compose.minio.yml run --rm duplicacy ./scripts/cat-path.sh etc/hostname
```

MinIO console:

- URL: `http://localhost:9301`
- User: value from `minio.env`
- Password: value from `minio.env`

## Pilot Test

```bash
cd ~/obsidian/3_key4/repo/duplicacy-client-backup-standard
cp pilots/dr1ftee223-dr1ftee/.env.example pilots/dr1ftee223-dr1ftee/.env
docker compose -p duplicacy-res501 -f docker-compose.minio.yml -f pilots/dr1ftee223-dr1ftee/docker-compose.override.yml run --rm duplicacy ./scripts/init-repo.sh
docker compose -p duplicacy-res501 -f docker-compose.minio.yml -f pilots/dr1ftee223-dr1ftee/docker-compose.override.yml run --rm duplicacy ./scripts/backup.sh
docker compose -p duplicacy-res501 -f docker-compose.minio.yml -f pilots/dr1ftee223-dr1ftee/docker-compose.override.yml run --rm duplicacy ./scripts/check.sh
```

## Important Notes

- Do not commit `.env`, `minio.env`, `tmp/`, or `minio-data/`.
- Replace all demo passwords before real use.
- Review filters before backing up broad paths such as `/home`.
- Duplicacy CLI licensing must be checked before commercial production use.

## References

- https://github.com/gilbertchen/duplicacy
- https://github.com/gilbertchen/duplicacy/wiki/Storage-Backends
- https://github-wiki-see.page/m/gilbertchen/duplicacy/wiki/Managing-Passwords
- https://github.com/gilbertchen/duplicacy/wiki/Include-Exclude-Patterns
