1.
Registrar: Gandi SAS
Creation Date: 2013-04-12T19:58:56Z
Registry Expiry Date: 2029-04-12T19:58:56Z
Domain Status: clientTransferProhibited https://icann.org/epp#clientTransferProhibited
Name Server: ns1.duckdns.org ... ns9.duckdns.org

2.
ubuntu@ip-172-31-16-35:~$ dig ns tesstllab012.duckdns.org +short

3.
;; ANSWER SECTION:
tesstllab012.duckdns.org. 60    IN      A       54.210.90.155
ubuntu@ip-172-31-16-35:~$ dig +short A tesstllab012.duckdns.org @ns1.duckdns.org
54.210.90.155

4.
root@ip-172-31-16-35:/var/www/html# wp option update siteurl "https://tesstllab012.duckdns.org" --path="$WP_PATH" --allow-root
Success: Updated 'siteurl' option.
root@ip-172-31-16-35:/var/www/html# wp option update home "https://tesstllab012.duckdns.org" --path="$WP_PATH" --allow-root
Success: Updated 'home' option.

5.
ubuntu@ip-172-31-16-35:~$ curl -I http://tesstllab012.duckdns.org
HTTP/1.1 301 Moved Permanently
Location: https://tesstllab012.duckdns.org/
root@ip-172-31-16-35:~$ curl -I https://tesstllab012.duckdns.org
HTTP/1.1 200 OK
Link: <https://tesstllab012.duckdns.org/wp-json/>; rel="https://api.w.org/"

6.
Congratulations, all simulated renewals succeeded: 
  /etc/letsencrypt/live/tesstllab012.duckdns.org/fullchain.pem (success)
NEXT                        LEFT LAST PASSED UNIT          ACTIVATES      
Thu 2026-12-24 03:55:46 UTC   6h -         - certbot.timer certbot.service

7.
org.                    172800  IN      NS      v0n3.pir-ns.org. ...
duckdns.org.            3600    IN      NS      ns1.duckdns.org. ...
tesstllab012.duckdns.org. 60    IN      A       54.210.90.155

8.
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 22399
;; ANSWER SECTION:
nope.tesstllab012.duckdns.org. 60 IN    A       54.210.90.155

9.
;; ->>HEADER<<- opcode: QUERY, status: NOERROR, id: 51692
;; AUTHORITY SECTION:
duckdns.org.            555     IN      SOA     ns1.duckdns.org. hostmaster.duckdns.org. 2026090702 6000 120 2419200 600

10.
nameserver 127.0.0.53
search ec2.internal
Current DNS Server: 172.31.0.2
hosts:          files dns

