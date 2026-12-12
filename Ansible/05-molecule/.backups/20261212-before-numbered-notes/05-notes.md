Лабораторна 05 — Molecule для WordPress
=======================================

Сценарій розташовано за шляхом `roles/wordpress/molecule/default/`:

- `molecule.yml` — ціль EC2, SSH-ключ і Testinfra verifier.
- `converge.yml` — резервне копіювання та застосування ролі `wordpress`.
- `tests/test_wordpress.py` — п'ять перевірок сервісу й HTTP.

Ціль: `ec2-54-197-161-164.compute-1.amazonaws.com`, користувач `ubuntu`.

Команди запускали з WSL.

Converge
--------

```bash
cd /home/artem/devops101/ansible/05-molecule/roles/wordpress
molecule converge
```

Перший запуск розгорнув стек WordPress; фінальний recap:

```text
ok=30  changed=22  unreachable=0  failed=0
```

На сервері резервні копії розміщені в `/root/ansible-backups/wordpress-before-molecule/`.

Idempotence
-----------

```bash
molecule idempotence
```

```text
ok=29  changed=0  unreachable=0  failed=0
Molecule executed 1 scenario (1 successful)
```

Verify
------

```bash
molecule verify
```

```text
5 passed
Molecule executed 1 scenario (1 successful)
```

Перевірки підтвердили: Apache запущений і enabled, порт 80 слухає, MariaDB слухає лише на `127.0.0.1:3306`, `wp-config.php` має режим `0640`, `wp-login.php` відповідає HTTP 200.

Тест відновлення: після `sudo systemctl stop apache2` команда `molecule verify` очікувано виявила зупинений Apache, закритий порт 80 і недоступну login-сторінку. Після `molecule converge` Apache запустився, повторний `molecule verify` завершився з `5 passed`.

Lint і syntax
-------------

```bash
cd /home/artem/devops101/ansible/05-molecule
ansible-lint roles/wordpress
```

```text
Passed: 0 failure(s), 0 warning(s) in 12 files processed
```

```bash
cd /home/artem/devops101/ansible/05-molecule/roles/wordpress
molecule syntax
```

```text
default > syntax: Executed: Successful
Molecule executed 1 scenario (1 successful)
```

Також пройшов `ansible-playbook --syntax-check` для `playbooks/site.yml`, `playbooks/verify.yml` і `playbooks/teardown.yml`.
