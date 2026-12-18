# 04 — Резервні копії MySQL

## 1. Акаунт і дамп

Перевірив базу і акаунт

```text
wordpress є
backup ще не було
```

Створив акаунт і видав права

```sql
CREATE USER 'backup'@'localhost' IDENTIFIED BY RANDOM PASSWORD;
GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, LOCK TABLES ON wordpress.* TO 'backup'@'localhost';
SHOW GRANTS FOR 'backup'@'localhost';
```

Вивід прав

```text
GRANT USAGE ON *.* TO `backup`@`localhost`
GRANT SELECT, LOCK TABLES, SHOW VIEW, EVENT, TRIGGER ON `wordpress`.* TO `backup`@`localhost`
```

Пароль записаний у `backup-grants.sql` і на сервері у `/etc/backup/db.cnf`

Файл доступу має правильні права

```text
/etc/backup             root:root 700
/etc/backup/db.cnf      root:root 600
```

Перевірка входу через файл

```text
backup@localhost
```

Дамп створився командою

```bash
sudo env DEST=/home/ubuntu/backups STAMP="$(date +%F-%H%M%S)" bash -o pipefail /usr/local/bin/backup-app.sh
```

Вивід

```text
backup command succeeded
```

Файл дампу

```text
/home/ubuntu/backups/wordpress-2026-12-18-135751.sql.gz
228K
gzip OK
10 рядків INSERT INTO
```

## 2. Перевірка відновлення

Дамп імпортував у `wordpress_verify`

```text
wordpress.wp_posts        4140216313
wordpress_verify.wp_posts 4140216313
wordpress.wp_users        2404450264
wordpress_verify.wp_users 2404450264
```

Контрольні суми збіглися. Після перевірки видалив `wordpress_verify`

## 3. Відновлення однієї таблиці

Перший дамп `wp_options` показав помилку про право `PROCESS` для tablespaces. У команді не було `--no-tablespaces`.

Файл мав розмір 1.2M, містив 2 рядки `INSERT INTO` і завершальний рядок дампу. Імпорт пройшов без помилок.

Після імпорту

```text
home    http://54.234.19.145
siteurl http://54.234.19.145
HTTP 200
```

Перевірка `curl | grep Location` нічого не вивела. Редирект не підтвердився. Для такого дампу треба додавати `--no-tablespaces`

## 4. Binary logs

Команда `SHOW VARIABLES LIKE 'log_bin'` показала

```text
log_bin ON
binlog.000001 — binlog.000017
```

Якщо є тільки дамп о 02:00, а збій стався о 17:00, без binary logs можна втратити до 15 годин змін. Збережені логи можна застосувати після дампу і відновити дані ближче до часу збою

## Висновок

Дамп створився, а тестове відновлення підтвердили контрольні суми. Binary logs увімкнені. Окремий редирект через `curl` не підтвердився.
