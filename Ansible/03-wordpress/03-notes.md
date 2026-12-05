Завдання 1
Змінні дефолтні поклав у roles/wordpress/defaults/main.yml
Паролі і свій заголовок wp_site_title поклав у inventories/group_vars/web/vars.yml
Файл roles/wordpress/vars/main.yml очистив
Перевірка на слово password у defaults і vars нічого не знайшла

Завдання 2
Синтаксис playbooks/verify.yml перевірив усе ок
У нормі verify.yml пройшов і сервіси apache2 і mariadb працювали
ec2-3-88-140-73.compute-1.amazonaws.com : ok=4 changed=0 unreachable=0 failed=0 skipped=0 rescued=0 ignored=0
Коли зупинив apache2 впала саме перевірка http з помилкою Connection refused і failed=1
Потім запустив site.yml і сервіси знову піднялися

Завдання 3
Спочатку була помилка ssh Permission denied publickey підключив ключ і запрацювало
Потім у verify.yml було 404 і не було wp-login.php бо в tasks не було задач ролі додав задачі і запустив site.yml
Після teardown.yml обидві перевірки test -d дали rc=1
site.yml розгортання
ec2-3-88-140-73.compute-1.amazonaws.com : ok=23 changed=9 unreachable=0 failed=0 skipped=0 rescued=0 ignored=0
verify.yml перевірка
ec2-3-88-140-73.compute-1.amazonaws.com : ok=4 changed=0 unreachable=0 failed=0 skipped=0 rescued=0 ignored=0
site.yml повторний запуск
ec2-3-88-140-73.compute-1.amazonaws.com : ok=20 changed=0 unreachable=0 failed=0 skipped=2 rescued=0 ignored=0
Перевірка title
title Artem WP Lab

Завдання 4
Зробив шаблон wordpress.conf.j2 з wp_server_admin і додав handler Reload Apache
Змінив wp_server_admin у group_vars і запустив site.yml спрацював RUNNING HANDLER wordpress Reload Apache
ec2-3-88-140-73.compute-1.amazonaws.com : ok=21 changed=2 unreachable=0 failed=0 skipped=2 rescued=0 ignored=0
Запустив site.yml ще раз без змін handler не запускався і changed було 0
ec2-3-88-140-73.compute-1.amazonaws.com : ok=20 changed=0 unreachable=0 failed=0 skipped=2 rescued=0 ignored=0

Завдання 5
Відклав до розділу AWS у курсі boto3 і botocore в venv закинув колекція amazon.aws вже стояла