-- Top five paths with status >= 400 during the last hour
SELECT path, COUNT(*) AS errors
FROM weblogs.requests
WHERE status >= 400
  AND ts >= NOW() - INTERVAL 1 HOUR
GROUP BY path
ORDER BY errors DESC
LIMIT 5;

-- Retain requests for 14 days
DELETE FROM weblogs.requests
WHERE ts < NOW() - INTERVAL 14 DAY;

-- IP values should be SHA-256 hashes
SELECT ip FROM weblogs.requests LIMIT 3;

-- LogQL: Grafana Explore > Loki, query type Instant
topk(5, sum by (path) (count_over_time(
  {filename="/var/log/apache2/other_vhosts_access.log"}
    | pattern `<_> <_> <_> <_> [<_>] "<method> <path> <_>" <status> <_>`
    | status >= 400 [1h])))

-- Bash fallback when Loki is unavailable:
-- cutoff=$(date -d '1 hour ago' +%s)
-- sudo awk -v start="$cutoff" 'BEGIN { split("Jan Feb Mar Apr May Jun Jul Aug Sep Oct Nov Dec", n, " "); for (i=1;i<=12;i++) m[n[i]]=i } $10>=400 { split(substr($5,2),t,/[\/:]/); if (length(t)==6 && m[t[2]] && mktime(sprintf("%d %d %d %d %d %d",t[3],m[t[2]],t[1],t[4],t[5],t[6]))>=start) print $0 }' /var/log/apache2/other_vhosts_access.log | cut -d' ' -f8 | sort | uniq -c | sort -nr | head -5
