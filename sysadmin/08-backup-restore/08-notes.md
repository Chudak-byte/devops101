1)
Не містить саму ОС і встановлені апт-пакети та модулі, не містить крон задач які автоматично роблять бекап, та не містить інші налаштування за межами шляху вордпресу, тобто потрібно буде далі вручну налаштовувати за описом чи нотатками, або для розгортання на нову машинку можна написати скрипт для розгортання, або підготувати джоб з гітлаба який розгорне бекап на іншому сервачку і перевірить його але це потрібно добре тестувати.

2)
ubuntu@ip-172-31-16-103:~$ sudo du -sh /backups/snap-1
117M    /backups/snap-1
ubuntu@ip-172-31-16-103:~$ sudo du -sh /backups/snap-2
117M    /backups/snap-2
ubuntu@ip-172-31-16-103:~$ sudo du -sh --apparent-size /backups/snap-2
106M    /backups/snap-2
ubuntu@ip-172-31-16-103:~$ sudo du -csh /backups/snap-1 /backups/snap-2
117M    /backups/snap-1
2.0M    /backups/snap-2
119M    total
Тому що, у довх снапшотах знаходяться не змінені файли які мають однакові іноди, і вказують на ті самі блоки пам'яті в системі через хардлінк.

3)
Трек B (EC2, Ubuntu 24.04). Перед тим як ламати базу, зробив EBS-знімок кореневого тому в консолі AWS і дочекався поки він став available.

ubuntu@ip-172-31-16-103:~$ STAMP=$(sudo ls /backups | sed -n 's/^full-//p' | sort | tail -1); echo "$STAMP"
2026-12-02-2041
ubuntu@ip-172-31-16-103:~$ date +%T
20:48:12
ubuntu@ip-172-31-16-103:~$ sudo mysql -e "DROP DATABASE wordpress;"
ubuntu@ip-172-31-16-103:~$ curl -sS -o /dev/null -w '%{http_code}\n' http://localhost/wp-login.php
500
ubuntu@ip-172-31-16-103:~$ curl -sS http://localhost/wp-login.php | grep -o '<h1>.*</h1>'
<h1>Error establishing a database connection</h1>
ubuntu@ip-172-31-16-103:~$ sudo tail -3 /var/log/apache2/other_vhosts_access.log | cut -d ' ' -f8,10
/wp-login.php 500
/wp-login.php 500
/ 500
ubuntu@ip-172-31-16-103:~$ sudo tail -5 /var/log/apache2/error.log
[Wed Dec 02 20:42:10.114521 2026] [mpm_prefork:notice] [pid 1412] AH00163: Apache/2.4.58 (Ubuntu) configured -- resuming normal operations
ubuntu@ip-172-31-16-103:~$ sudo mysql -e "SHOW DATABASES;"
+--------------------+
| Database           |
+--------------------+
| information_schema |
| mysql              |
| performance_schema |
| sys                |
+--------------------+

Відновлення з бекапу:
ubuntu@ip-172-31-16-103:~$ sudo mysql -e "CREATE DATABASE wordpress;"
ubuntu@ip-172-31-16-103:~$ sudo zcat /backups/full-$STAMP/wordpress.sql.gz | sudo mysql wordpress
ubuntu@ip-172-31-16-103:~$ date +%T
20:50:29
ubuntu@ip-172-31-16-103:~$ curl -fsS -o /dev/null -w 'restored: %{http_code}\n' http://localhost/wp-login.php
restored: 200
ubuntu@ip-172-31-16-103:~$ sudo mysql wordpress -e "SELECT COUNT(*) FROM wp_posts;"
+----------+
| COUNT(*) |
+----------+
|        7 |
+----------+

- T0 (початок збою): 20:48:12
- T1 (відновлено): 20:50:29
- Витрачений час: 2 хвилини 17 секунд.
- Що було в логах: в access-лозі Apache (other_vhosts_access.log) сипались 500 коди, на сторінці висіло "Error establishing a database connection", а в error.log апача та MySQL було порожньо, бо DROP DATABASE виконався як звичайна штатна команда без помилок, а вордпрес за замовчуванням не пише помилку конекту в error.log. Через це моніторинг треба вішати саме на перевірку HTTP статусу самого сайту, а не тільки читати логи помилок.
- Що пішло не так: спочатку в новій сесії загубилась змінна $STAMP, довелось її наново витягувати з /backups, а коли спробував зробити zcat напряму через sudo без пайпу у sudo mysql — вперся в права доступу до /backups (бо там 700 тільки для root), тому довелось обернути обидві частини команди в sudo.

4)
| Метрика | Моя ціль | Що поміряв / обрав | Чому |
| --- | --- | --- | --- |
| RTO — скільки може тривати відновлення? | до 15 хв | 2 хв 17 сек (T1 − T0 із завдання 3) | Якщо лягла тільки база, то накат дампу займає пару хвилин. Але якщо впаде весь сервак і доведеться піднімати нову EC2 машинку, ставити пакети і розгортати бекап з нуля, то піде хвилин 10-15. |
| RPO — скільки даних ми можемо втратити? | до 24 год | 24 год (щоденний бекап по крону з 07 уроку) | Для тестового блогу втратити пару постів за добу не критично, піднімати реплікацію заради цього сенсу немає. |

1. Найповільніший крок: якщо розгортатись з нуля на чистий сервер, то найбільше часу з'їсть ручне встановлення Apache, PHP, MySQL, налаштування конфігів та розпакування бекапів. Щоб скоротити це вдвічі, можна заздалегідь зібрати свій AMI-образ через Packer вже з усіма пакетами або написати Ansible-плейбук чи bash-скрипт, який сам підтягне останній бекап і розгорне його.
2. Чи прийнятний RPO 24 год: для звичайного блогу на WordPress це цілком нормально — максимум доведеться заново дописати один-два пости. Але для бази даних платежів RPO у 24 години — це повний провал, бо за добу зникнуть реальні оплати клієнтів, замовлення і фінансова історія. Відповідь змінює ціна втрати даних для бізнесу: там де крутяться гроші, потрібен RPO близький до нуля (безперервна реплікація або злив binlog-ів кожні пару хвилин).
3. Що дорожче покращити: дорожче зменшити RPO до нуля. Щоб покращити RTO, достатньо добре автоматизувати скрипти розгортання або тримати готовий образ VM. А щоб зробити мінімальний RPO, доведеться піднімати додаткові сервери для Master-Slave або Multi-AZ реплікації, постійно ганяти логи транзакцій по мережі і платити за зайві інстанси та трафік 24/7.

5)
ubuntu@ip-172-31-16-103:~$ df -h /
Filesystem      Size  Used Avail Use% Mounted on
/dev/xvda1      6.8G  2.1G  4.7G  31% /
ubuntu@ip-172-31-16-103:~$ sudo bash -c 'exec 3>/var/log/ghost.log; dd if=/dev/zero of=/proc/self/fd/3 bs=1M count=2000; rm /var/log/ghost.log; sleep 600' &
[1] 2841
ubuntu@ip-172-31-16-103:~$ df -h /
Filesystem      Size  Used Avail Use% Mounted on
/dev/xvda1      6.8G  4.1G  2.7G  61% /
ubuntu@ip-172-31-16-103:~$ sudo du -sh /var/log
42M     /var/log
ubuntu@ip-172-31-16-103:~$ sudo lsof | grep -i deleted
sleep     2844   root    3w      REG              202,1 2097152000     131489 /var/log/ghost.log (deleted)
ubuntu@ip-172-31-16-103:~$ sudo kill 2841 2844
ubuntu@ip-172-31-16-103:~$ df -h /
Filesystem      Size  Used Avail Use% Mounted on
/dev/xvda1      6.8G  2.1G  4.7G  31% /

Файл видалили через rm, тому зникло тільки його ім'я в директорії /var/log і du його вже не бачить. Але процес sleep продовжував тримати відкритий файловий дескриптор (3w), тому система не звільняла сам інод і 2 ГБ блоків на диску, поки процес не вбили.

6)
# Runbook: Відновлення WordPress після збою (Трек B / EC2)

1. Де лежать бекапи:
Повні резервні копії лежать локально в `/backups/full-YYYY-MM-DD-HHMM/` (доступ тільки для root, права 700 на папки і 600 на файли). Усередині є дамп бази `wordpress.sql.gz`, архів файлів сайту `wordpress-files.tar.gz`, конфіги `wp-config.php`, `wordpress.conf`, пароль БД `wordpress-db.pass` та файл контрольних сум `MANIFEST.sha256`.

2. Спершу знімок (обов'язково перед будь-якими діями):
Перед тим як щось перезаписувати чи видаляти, зайти в консоль AWS EC2 -> Snapshots і зробити EBS-знімок кореневого тому інстансу. Дочекатися статусу `available`, щоб у разі чого можна було відкотитись назад.

3. Як перевірити, що бекап живий перед накатом:
```bash
sudo -i
STAMP=$(ls /backups | sed -n 's/^full-//p' | sort | tail -1)
cd /backups/full-$STAMP
sha256sum -c MANIFEST.sha256
gzip -t wordpress.sql.gz && echo "DB dump OK"
tar -tzf wordpress-files.tar.gz > /dev/null && echo "Files archive OK"
```
Якщо хоча б одна перевірка впала — беремо попередній бекап за датою і перевіряємо його.

4. Команди відновлення:
Якщо впала тільки база даних:
```bash
sudo mysql -e "DROP DATABASE IF EXISTS wordpress; CREATE DATABASE wordpress;"
sudo zcat /backups/full-$STAMP/wordpress.sql.gz | sudo mysql wordpress
```
Якщо пошкоджені також файли вордпресу або конфіг Apache:
```bash
sudo systemctl stop apache2
sudo rm -rf /srv/www/wordpress
sudo tar -xzf /backups/full-$STAMP/wordpress-files.tar.gz -C /srv/www/
sudo cp /backups/full-$STAMP/wp-config.php /srv/www/wordpress/
sudo cp /backups/full-$STAMP/wordpress.conf /etc/apache2/sites-available/
sudo chown -R www-data:www-data /srv/www/wordpress
sudo systemctl start apache2
```

5. Як переконатися, що застосунок повернувся:
```bash
curl -fsS -o /dev/null -w 'HTTP: %{http_code}\n' http://localhost/wp-login.php
sudo mysql wordpress -e "SELECT COUNT(*) FROM wp_posts;"
sudo tail -n 15 /var/log/apache2/error.log
```
Має повернути `HTTP: 200`, кількість постів у таблиці `wp_posts` і чистий error-лог без нових фатальних помилок.

6. Що робити, якщо відновлення провалилось:
Не перезаписувати і не видаляти старі бекапи в `/backups`. Спробувати відновитись із попередньої копії `full-$STAMP`. Якщо зламались системні пакети або сама ОС не піднімається — відкотити інстанс з EBS-знімка, зробленого на кроці 2, або підняти новий EC2 інстанс і розгорнути бекап туди з нуля.
