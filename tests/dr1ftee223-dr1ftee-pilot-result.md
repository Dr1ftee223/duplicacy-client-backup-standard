# Pilot result - dr1ftee223/dr1ftee

Date: 2026-08-12

## Result

Passed locally against MinIO.

## Pilot settings

- Client: `dr1ftee223`
- Server: `dr1ftee`
- Storage: `minio://us-east-1@minio:9000/duplicacy-backups/dr1ftee223/dr1ftee`
- Requested paths:
  - `/etc`
  - `/home`
  - `/var/www`

## Verified

- Repository initialization works after empty storage prefix cleanup.
- Backup creates revision 1.
- `duplicacy check -a -chunks` verifies all chunks.
- Single-file read works.

## Evidence

- Revision: 1
- Snapshot ID: `dr1ftee223-dr1ftee`
- Files: 1848
- Source size: about 5.7 MiB
- Uploaded data: about 2.8 MiB
- Verified chunks: 6
- `cat-path.sh etc/hostname` returned `Dr1ftee`.

## Notes

The pilot filter intentionally covers broad requested paths. Before production use, review the `/home` scope carefully because it can contain SSH keys, application secrets, local repositories, cache, and temporary files.
