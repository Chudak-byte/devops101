#!/usr/bin/env bash
set -euo pipefail

LOG=/var/log/apache2/other_vhosts_access.log
OUT=/var/lib/mysql-files/requests.tsv

total=$(wc -l < "$LOG")
echo "Рядків у журналі: $total"

awk '
BEGIN { OFS = "\t" }
{
  method = $7
  gsub(/^"/, "", method)

  if (method !~ /^(GET|POST|HEAD|PUT|DELETE|OPTIONS|PATCH|CONNECT|TRACE)$/) {
    skipped++
    next
  }

  ts = $5
  gsub(/^\[/, "", ts)

  path = $8
  gsub(/^"/, "", path)
  gsub(/"$/, "", path)

  bytes = $11
  gsub(/"$/, "", bytes)

  print ts, $2, method, path, $10, bytes
  kept++
}
END {
  print "Валідних рядків: " kept > "/dev/stderr"
  print "Пропущено рядків: " skipped > "/dev/stderr"
}
' "$LOG" > "$OUT"

chmod 644 "$OUT"

sudo mysql weblogs -e "TRUNCATE requests;
  LOAD DATA INFILE '/var/lib/mysql-files/requests.tsv' INTO TABLE requests
  (@ts, @ip, method, path, status, @bytes)
  SET ts = STR_TO_DATE(@ts, '%d/%b/%Y:%H:%i:%s'),
      ip = SHA2(@ip, 256),
      bytes = NULLIF(@bytes, '-')"
