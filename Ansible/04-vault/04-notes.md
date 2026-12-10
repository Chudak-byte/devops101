1) 
artem@DESKTOP-95C7VUU:~/04-vault$ ls -la ~/04-vault/inventories/group_vars/web/ && find ~ -maxdepth 3 -name "site.yml" -o -name "teardown.yml" 2>/dev/null
total 16
drwxr-xr-x 2 artem artem 4096 Dec 10 19:12 .
drwxr-xr-x 4 artem artem 4096 Dec 10 17:37 ..
-rwxr-xr-x 1 artem artem  157 Dec 10 17:46 vars.yml
-rw------- 1 artem artem  614 Dec 10 19:12 vault.yml

artem@DESKTOP-95C7VUU:~/04-vault$ ansible-vault encrypt ~/04-vault/inventories/group_vars/web/vault.yml && head -1 ~/04-vault/inventories/group_vars/web/vault.yml
Encryption successful
$ANSIBLE_VAULT;1.1;AES256

artem@DESKTOP-95C7VUU:~/04-vault$ cat ~/04-vault/inventories/group_vars/web/vars.yml && echo "---" && head -n 3 ~/04-vault/inventories/group_vars/web/vault.yml
mysql_root_password: "{{ vault_mysql_root_password }}"
wp_db_password: "{{ vault_wp_db_password }}"
wp_admin_password: "{{ vault_wp_admin_password }}"

wp_site_title: "Artem WP Lab"
wp_server_admin: "ops@example.com"
---
$ANSIBLE_VAULT;1.1;AES256
34343563323162306130333337636564353634643663313838666663393335363637373061356530
3263323062656637396363316262356238383037303636640a666261373639316631393231613061

artem@DESKTOP-95C7VUU:~/04-vault$ cd ~/04-vault && grep -rnE 'change-me|mypassword' inventories/ roles/ ; head -1 inventories/group_vars/*/vault.yml ; curl -s -o /dev/null -w "%{http_code}\n" -u prom http://localhost:9090/-/ready
==> inventories/group_vars/all/vault.yml <==
$ANSIBLE_VAULT;1.1;AES256

==> inventories/group_vars/web/vault.yml <==
$ANSIBLE_VAULT;1.1;AES256
Enter host password for user 'prom':
200

2) 
artem@DESKTOP-95C7VUU:~/04-vault$ cd ~/04-vault && curl -s -o /dev/null -w "old:%{http_code}\n" -u prom:'87-Enedib' http://localhost:9090/-/ready && curl -s -o /dev/null -w "new:%{http_code}\n" -u prom:'prom' http://localhost:9090/-/ready && ansible-playbook playbooks/prom.yml --become -K
old:401
new:200
...
PLAY RECAP ************************************************************************************************
localhost                  : ok=74   changed=0    unreachable=0    failed=0    skipped=25   rescued=0    ignored=0