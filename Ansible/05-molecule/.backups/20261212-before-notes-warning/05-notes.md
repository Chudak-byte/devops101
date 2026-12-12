# Лабораторна 05 — результати за завданнями

Molecule-сценарій: `roles/wordpress/molecule/default/`.
Команди виконувались із WSL у каталозі проєкту.

## 1. Converge

```bash
cd ~/devops101/ansible/05-molecule/roles/wordpress
molecule converge
```

```text
PLAY RECAP
ec2-54-197-161-164.compute-1.amazonaws.com : ok=29  changed=0  unreachable=0  failed=0  skipped=4
default ➜ converge: Executed: Successful
Molecule executed 1 scenario (1 successful)
```

## 2. Idempotence

Перший виклик містив помилку в назві команди: `molecule indempotence`. Правильна команда:

```bash
molecule idempotence
```

```text
PLAY RECAP
ec2-54-197-161-164.compute-1.amazonaws.com : ok=29  changed=0  unreachable=0  failed=0  skipped=4
default ➜ idempotence: Executed: Successful
Molecule executed 1 scenario (1 successful)
```

## 3. Verify / Testinfra

```bash
molecule verify
```

```text
test_apache_is_running_and_enabled  PASSED
test_http_port_80_is_listening     PASSED
test_mariadb_is_loopback_only      PASSED
test_wp_config_is_private          PASSED
test_wordpress_login_page_returns_200 PASSED

5 passed in 4.50s
default ➜ verify: Executed: Successful
Molecule executed 1 scenario (1 successful)
```

## 4. Ansible lint

```bash
cd ~/devops101/ansible/05-molecule
ansible-lint roles/wordpress/
ansible-lint roles/wordpress
```

```text
Passed: 0 failure(s), 0 warning(s) in 12 files processed of 12 encountered.
Last profile that met the validation criteria was 'production'.
```

У консолі також показані попередження Ansible про DSA та дубльовану інсталяцію `community.mysql`; вони не вплинули на результат lint.

## 5. Molecule syntax і syntax-check плейбуків

```bash
cd ~/devops101/ansible/05-molecule/roles/wordpress
molecule syntax
```

```text
default ➜ syntax: Executed: Successful
Molecule executed 1 scenario (1 successful)
```

Окремо виконано `ansible-playbook --syntax-check` для `playbooks/site.yml`, `playbooks/teardown.yml` і `playbooks/verify.yml`; усі три завершились успішно.

## 6. Failure injection: відновлення Apache

На EC2 зупинено Apache командою `sudo systemctl stop apache2`. Після цього `molecule verify` очікувано виявив зупинений сервіс, закритий порт 80 та недоступний `wp-login.php`. `molecule converge` повторно запустив Apache; наступний `molecule verify` завершився з `5 passed`.
