#!/usr/bin/env bash
set -euo pipefail

DEST="${DEST:-/home/ubuntu/backups}"
STAMP="${STAMP:-$(date +%F-%H%M%S)}"

mkdir -p "$DEST"

mysqldump --defaults-extra-file=/etc/backup/db.cnf --single-transaction \
  --no-tablespaces --set-gtid-purged=OFF wordpress \
  | gzip > "${DEST}/wordpress-${STAMP}.sql.gz"
