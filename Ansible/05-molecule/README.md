# Ansible Molecule: WordPress на EC2

Цей каталог містить роль WordPress, сценарій Molecule і команди для роботи з WSL та EC2.

## 1. WSL: перевірити адресу та SSH

Публічна адреса WSL/домашньої мережі має бути дозволена в AWS Security Group для TCP/22. Приватну адресу WSL з діапазону `172.x.x.x` у правило не додавайте.

```bash
cd /home/artem/devops101
chmod 400 key-lab-devops101.pem
curl -4 https://checkip.amazonaws.com
ssh -i key-lab-devops101.pem ubuntu@ec2-54-197-161-164.compute-1.amazonaws.com
```

Якщо підключатися кнопкою **Connect → EC2 Instance Connect** у консолі AWS, у Security Group окремо потрібен SSH source managed prefix list `com.amazonaws.us-east-1.ec2-instance-connect`. Для звичайного SSH із WSL залиште правило з вашою поточною публічною IP/32.

## 2. EC2: підготувати вебсервер і БД

На EC2 перевірте ОС та служби:

```bash
cat /etc/os-release
sudo systemctl status ssh apache2 mariadb --no-pager
```

Bootstrap-скрипт курсу завантажується і запускається так:

```bash
cd /home/ubuntu
curl -fsSLO https://lms.x-ops.io/labfiles/sysadmin/setup-wordpress.sh
sudo bash setup-wordpress.sh
```

**Сумісність із цією роллю:** перевірений скрипт створює сайт у `/srv/www/wordpress` і встановлює пакет `mysql-server`. Роль Molecule з цього каталогу використовує `/var/www/html/wordpress` та MariaDB. Встановлення `mysql-server` на цю Ubuntu конфліктує з `mariadb-server`; не запускайте ці два способи встановлення разом, доки не обрано один узгоджений варіант.

## 3. WSL: запустити Molecule

Поточний сценарій налаштований на EC2 host `ec2-54-197-161-164.compute-1.amazonaws.com`, користувача `ubuntu` і ключ `key-lab-devops101.pem`.

```bash
cd /home/artem/devops101/ansible/05-molecule/roles/wordpress
molecule dependency
molecule converge
molecule idempotence
molecule verify
```

Статичні перевірки запускаються з кореня цього каталогу:

```bash
cd /home/artem/devops101/ansible/05-molecule
ansible-lint roles/wordpress
ansible-playbook --syntax-check playbooks/site.yml
ansible-playbook --syntax-check playbooks/verify.yml
ansible-playbook --syntax-check playbooks/teardown.yml
```

`verify.yml` перевіряє HTTP та стан Apache/MariaDB. Testinfra перевіряє Apache, TCP/80, локальний bind MariaDB на `127.0.0.1:3306`, режим `0640` для `wp-config.php` і HTTP 200 на `/wp-login.php`.

## 4. Перевірка відновлення Apache

Цей тест короткочасно зупиняє Apache. Запускайте його лише тоді, коли допустима коротка перерва в роботі сайту:

```bash
# На EC2:
sudo systemctl stop apache2

# У WSL:
cd /home/artem/devops101/ansible/05-molecule/roles/wordpress
molecule verify       # очікується помилка сервісу/HTTP
molecule converge     # роль має запустити Apache знову
molecule verify       # перевірки мають пройти
```

## 5. Резервні копії

Перед Molecule сценарій зберігає на EC2 наявні WordPress-файли та дамп баз у `/root/ansible-backups/wordpress-before-molecule/` із правами доступу для root. Зміни шаблонів конфігурації також зберігають попередні файли через параметр Ansible `backup: true`.

Локальні копії початкових конфігів лежать у `.backups/`. Не запускайте `playbooks/teardown.yml` на робочому інстансі без потреби: він видаляє WordPress-файли та базу `wordpress`.
