#!/bin/bash
# RECONSTRUCTED CP08 example, not a recovered or live-tested script.
# Infrastructure identifiers anonymized for privacy.
# Added review safeguards: root/path preflight, explicit PATH, parameterized path.
set -euo pipefail
umask 077
export PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
if [[ ${EUID} -ne 0 ]]; then
    echo 'Run only as root in a reviewed private lab.' >&2
    exit 1
fi
: "${PROJECT_PATH:?Set the actual deployment directory privately}"
if [[ "$PROJECT_PATH" == *'<'* || ! -d "$PROJECT_PATH" ]]; then
    echo 'Replace the placeholder with a reviewed deployment directory.' >&2
    exit 1
fi
PROJECT_PATH=$(realpath -- "$PROJECT_PATH")
if [[ ! -f "$PROJECT_PATH/compose.yaml" ]]; then
    echo 'Expected reviewed compose.yaml is absent.' >&2
    exit 1
fi
BACKUP_ROOT=${BACKUP_ROOT:-/var/backups/lab-app}
BACKUP_ROOT=$(realpath -m -- "$BACKUP_ROOT")
install -d -m 700 -- "$BACKUP_ROOT"
STAMP=$(date +%F_%H-%M-%S)
DEST="$BACKUP_ROOT/$STAMP.partial"
mkdir -- "$DEST"
cd -- "$PROJECT_PATH"
docker compose exec -T db sh -c 'pg_dump -U "$POSTGRES_USER" -d "$POSTGRES_DB" -Fc' > "$DEST/database.dump"
tar -czf "$DEST/application.tar.gz" -C "$(dirname -- "$PROJECT_PATH")" "$(basename -- "$PROJECT_PATH")"
tar -czf "$DEST/nginx.tar.gz" -C /etc nginx
docker compose exec -T web tar -czf - -C /data media backups > "$DEST/volumes.tar.gz"
docker compose exec -T db pg_restore --list < "$DEST/database.dump" > /dev/null
tar -tzf "$DEST/application.tar.gz" > /dev/null
tar -tzf "$DEST/nginx.tar.gz" > /dev/null
tar -tzf "$DEST/volumes.tar.gz" > /dev/null
mv -T -- "$DEST" "$BACKUP_ROOT/$STAMP"
printf 'Backup completed: %s/%s\n' "$BACKUP_ROOT" "$STAMP"
