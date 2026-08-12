# MinIO smoke test - Duplicacy

Date: 2026-08-12

## Result

Passed.

## Environment

- Compose file: `materials/docker-compose.minio.yml`
- Project name used for testing: `duplicacy-res501`
- MinIO UI: `http://localhost:9301`
- MinIO API: `http://localhost:9300`
- Bucket: `duplicacy-backups`
- Test prefix: `local-test`
- Storage URL: `minio://us-east-1@minio:9000/duplicacy-backups/local-test`

## Verified

- Duplicacy image builds successfully.
- MinIO starts locally.
- Bucket is created by `minio-init`.
- Repository initialization works.
- Backup creates revision 1.
- Repository listing works.
- Repository check verifies all chunks.
- Single-file read works with `cat-path.sh`.

## Evidence

- Backup source: `/workspace/tmp/source`
- Files backed up: 3
- Uploaded chunks: 4
- `cat-path.sh etc/hostname` returned `Dr1ftee`
- MinIO contains `config`, `chunks/`, and `snapshots/is-23-res-501-local/1`.
