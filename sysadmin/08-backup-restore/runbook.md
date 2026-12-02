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
