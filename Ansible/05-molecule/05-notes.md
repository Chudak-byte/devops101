artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles/wordpress$ molecule converge
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
INFO     default ➜ discovery: scenario test matrix: dependency, create, prepare, converge
INFO     default ➜ dependency: Executing
  ┌──────────────────────────────────────────────────────────────────────────────────
  │ ansible-galaxy install
  │   --role-file /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/requirements.yml
  │ 
  │ /home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18:
  │   CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  │   from cryptography.hazmat.primitives.asymmetric.dsa import (
  │ Skipping install, no requirements found
  └─ Return code: 0 ─────────────────────────────────────────────────────────────────
INFO     default ➜ dependency: Dependency completed successfully.
  ┌──────────────────────────────────────────────────────────────────────────────────
  │ ansible-galaxy collection
  │   install
  │   --requirements-file /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/collections.yml
  │ 
  │ /home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18:
  │   CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  │   from cryptography.hazmat.primitives.asymmetric.dsa import (
  │ Starting galaxy collection install process
  │ Nothing to do. All requested collections are already installed. If you want to reinstall them, consider using `--force`.
  └─ Return code: 0 ─────────────────────────────────────────────────────────────────
INFO     default ➜ dependency: Dependency completed successfully.
INFO     default ➜ dependency: Executed: Successful
INFO     default ➜ create: Executing
WARNING  default ➜ create: Skipping, instances already created.
INFO     default ➜ create: Executed: Skipped (Skipping, instances already created.)
INFO     default ➜ prepare: Executing
WARNING  default ➜ prepare: Executed: Missing playbook (Remove from converge_sequence to suppress)
INFO     default ➜ converge: Executing
  ┌──────────────────────────────────────────────────────────────────────────────────
  │ ansible-playbook --inventory /home/artem/.ansible/tmp/molecule.V2Rz.default/inventory
  │   --skip-tags molecule-notest,notest
  │   /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/converge.yml
  │ 
  │ /home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18:
  │   CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  │   from cryptography.hazmat.primitives.asymmetric.dsa import (
  │ 
  │ PLAY [Converge WordPress on the EC2 target] ************************************
  │ 
  │ TASK [Gathering Facts] *********************************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Create a protected backup directory] *************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check whether the initial backup pass is complete] ***********************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing WordPress directory] *******************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing WordPress backup] **********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Back up existing WordPress files before convergence] *********************
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Restrict WordPress files backup permissions] *****************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing MariaDB service] ***********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing database backup] ***********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Back up all MariaDB databases before convergence] ************************
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Restrict database backup permissions] ************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Mark the initial backup pass complete] ***********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure web group exists] *************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure web user exists] **************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Refresh the apt cache (at most once an hour)] ****************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Install Apache, PHP, and MariaDB (Debian/Ubuntu)] ************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure services are enabled and running] *********************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com] => (item=apache2)
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com] => (item=mariadb)
  │ 
  │ TASK [wordpress : Bind MariaDB to loopback only] *******************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Enable Apache rewrite module (permalinks)] *******************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure index.php takes precedence (DirectoryIndex)] **********
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create WordPress vhost with .htaccess allowed] ***************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Enable WordPress site] ***************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Disable default Apache site (avoid default landing page)] ****
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure MySQL Python driver is present (for community.mysql)] ***
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create WordPress database] ***********************************
  │ [WARNING]: MariaDB has been detected: its support will be dropped in 6.0.0. For MariaDB automation, please use the ansible.mariadb collection
  │   instead.
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create WordPress DB user with privileges] ********************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Download WordPress (pinned version, checksum verified)] ******
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Unpack WordPress] ********************************************
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure WordPress directory ownership] ************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Render wp-config.php] ****************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Install wp-cli (pinned release, checksum verified)] **********
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Check whether WordPress is already installed] ****************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create the site and the admin account (no public wizard)] ****
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ PLAY RECAP *********************************************************************
  │ ec2-54-197-161-164.compute-1.amazonaws.com : ok=29   changed=0    unreachable=0    failed=0    skipped=4    rescued=0    ignored=0
  │ 
  └─ Return code: 0 ─────────────────────────────────────────────────────────────────
INFO     default ➜ converge: Executed: Successful
WARNING  Molecule executed 1 scenario (1 missing files)

DETAILS                                                                        
default ➜ dependency: Executed: Successful
default ➜ create: Executed: Skipped (Skipping, instances already created.)
default ➜ prepare: Executed: Missing playbook (Remove from converge_sequence to suppress)
default ➜ converge: Executed: Successful

SCENARIO RECAP                                                                 
default                   : actions=4  successful=1  disabled=0  skipped=1  missing=1  failed=0

artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles/wordpress$ molecule indempotence
Usage: molecule [OPTIONS] COMMAND [ARGS]...
Try 'molecule --help' for help.

Error: No such command 'indempotence'. Did you mean 'idempotence'?
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles/wordpress$ molecule idempotence
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
INFO     default ➜ discovery: scenario test matrix: idempotence
INFO     default ➜ idempotence: Executing
  ┌──────────────────────────────────────────────────────────────────────────────────
  │ ansible-playbook --inventory /home/artem/.ansible/tmp/molecule.V2Rz.default/inventory
  │   --skip-tags molecule-notest,notest,molecule-idempotence-notest
  │   /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/converge.yml
  │ 
  │ /home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18:
  │   CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  │   from cryptography.hazmat.primitives.asymmetric.dsa import (
  │ 
  │ PLAY [Converge WordPress on the EC2 target] ************************************
  │ 
  │ TASK [Gathering Facts] *********************************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Create a protected backup directory] *************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check whether the initial backup pass is complete] ***********************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing WordPress directory] *******************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing WordPress backup] **********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Back up existing WordPress files before convergence] *********************
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Restrict WordPress files backup permissions] *****************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing MariaDB service] ***********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Check for an existing database backup] ***********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Back up all MariaDB databases before convergence] ************************
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Restrict database backup permissions] ************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [Mark the initial backup pass complete] ***********************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure web group exists] *************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure web user exists] **************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Refresh the apt cache (at most once an hour)] ****************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Install Apache, PHP, and MariaDB (Debian/Ubuntu)] ************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure services are enabled and running] *********************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com] => (item=apache2)
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com] => (item=mariadb)
  │ 
  │ TASK [wordpress : Bind MariaDB to loopback only] *******************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Enable Apache rewrite module (permalinks)] *******************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure index.php takes precedence (DirectoryIndex)] **********
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create WordPress vhost with .htaccess allowed] ***************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Enable WordPress site] ***************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Disable default Apache site (avoid default landing page)] ****
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure MySQL Python driver is present (for community.mysql)] ***
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create WordPress database] ***********************************
  │ [WARNING]: MariaDB has been detected: its support will be dropped in 6.0.0. For MariaDB automation, please use the ansible.mariadb collection
  │   instead.
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create WordPress DB user with privileges] ********************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Download WordPress (pinned version, checksum verified)] ******
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Unpack WordPress] ********************************************
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Ensure WordPress directory ownership] ************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Render wp-config.php] ****************************************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Install wp-cli (pinned release, checksum verified)] **********
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Check whether WordPress is already installed] ****************
  │ ok: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ TASK [wordpress : Create the site and the admin account (no public wizard)] ****
  │ skipping: [ec2-54-197-161-164.compute-1.amazonaws.com]
  │ 
  │ PLAY RECAP *********************************************************************
  │ ec2-54-197-161-164.compute-1.amazonaws.com : ok=29   changed=0    unreachable=0    failed=0    skipped=4    rescued=0    ignored=0
  │ 
  └─ Return code: 0 ─────────────────────────────────────────────────────────────────
INFO     default ➜ idempotence: Executed: Successful
INFO     Molecule executed 1 scenario (1 successful)

DETAILS                                                                        
default ➜ idempotence: Executed: Successful

SCENARIO RECAP                                                                 
default                   : actions=1  successful=1  disabled=0  skipped=0  missing=0  failed=0

artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles/wordpress$ molecule verify
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
INFO     default ➜ discovery: scenario test matrix: verify
INFO     default ➜ verify: Executing
INFO     default ➜ verify: Executing Testinfra tests found in /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/tests/...
  ┌──────────────────────────────────────────────────────────────────────────────────
  │ pytest --ansible-inventory /home/artem/.ansible/tmp/molecule.V2Rz.default/inventory
  │   --connection ansible
  │   -p no:cacheprovider
  │   --ssh-identity-file /home/artem/devops101/ansible/05-molecule/roles/wordpress/../../../../key-lab-devops101.pem
  │   --verbose /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/tests/test_wordpress.py
  │ 
  │ ============================= test session starts ==============================
  │ platform linux -- Python 3.12.3, pytest-9.2.0, pluggy-1.7.0 -- /home/artem/.local/share/pipx/venvs/molecule/bin/python
  │ rootdir: /home/artem
  │ plugins: testinfra-10.2.2, platformdirs-4.14.10
  │ collecting ... collected 5 items
  │ 
  │ tests/test_wordpress.py::test_apache_is_running_and_enabled[ansible://ec2-54-197-161-164.compute-1.amazonaws.com] PASSED [ 20%]
  │ tests/test_wordpress.py::test_http_port_80_is_listening[ansible://ec2-54-197-161-164.compute-1.amazonaws.com] PASSED [ 40%]
  │ tests/test_wordpress.py::test_mariadb_is_loopback_only[ansible://ec2-54-197-161-164.compute-1.amazonaws.com] PASSED [ 60%]
  │ tests/test_wordpress.py::test_wp_config_is_private[ansible://ec2-54-197-161-164.compute-1.amazonaws.com] PASSED [ 80%]
  │ tests/test_wordpress.py::test_wordpress_login_page_returns_200[ansible://ec2-54-197-161-164.compute-1.amazonaws.com] PASSED [100%]
  │ 
  │ ============================== 5 passed in 4.50s ===============================
  └─ Return code: 0 ─────────────────────────────────────────────────────────────────
INFO     default ➜ verify: Verifier completed successfully.
INFO     default ➜ verify: Executed: Successful
INFO     Molecule executed 1 scenario (1 successful)

DETAILS                                                                        
default ➜ verify: Executed: Successful

SCENARIO RECAP                                                                 
default                   : actions=1  successful=0  disabled=0  skipped=0  missing=0  failed=0

artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles/wordpress$ cd ..
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles$ cd ..
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ ansible-lint roles/wordpress/
/home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
WARNING  Another version of 'community.mysql' 5.0.2 was found installed in /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible_collections, only the first one will be used, 5.0.2 (/home/artem/.ansible/collections/ansible_collections).
WARNING  Directory expansion discovered 11 file(s). If this is more than expected, use 'exclude_paths' in your ansible-lint configuration to narrow the scope. See: https://docs.ansible.com/projects/lint/configuring/
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.

Passed: 0 failure(s), 0 warning(s) in 12 files processed of 12 encountered. Last profile that met the validation criteria was 'production'.
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ ansible-lint roles/wordpress
/home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
WARNING  Another version of 'community.mysql' 5.0.2 was found installed in /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible_collections, only the first one will be used, 5.0.2 (/home/artem/.ansible/collections/ansible_collections).
WARNING  Directory expansion discovered 11 file(s). If this is more than expected, use 'exclude_paths' in your ansible-lint configuration to narrow the scope. See: https://docs.ansible.com/projects/lint/configuring/
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
WARNING  /home/artem/.local/share/pipx/venvs/molecule/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18 CryptographyDeprecationWarning DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.

Passed: 0 failure(s), 0 warning(s) in 12 files processed of 12 encountered. Last profile that met the validation criteria was 'production'.
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ cd roles/wordpress/
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles/wordpress$ molecule syntax
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
WARNING  default ➜ config: The scenario config file ('/home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/molecule.yml') has been modified since the scenario was created. If recent changes are important, reset the scenario with 'molecule destroy' to clean up created items or 'molecule reset' to clear current configuration.
INFO     default ➜ discovery: scenario test matrix: syntax
INFO     default ➜ syntax: Executing
  ┌──────────────────────────────────────────────────────────────────────────────────
  │ ansible-playbook --inventory /home/artem/.ansible/tmp/molecule.V2Rz.default/inventory
  │   --skip-tags molecule-notest,notest
  │   --syntax-check /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/converge.yml
  │ 
  │ /home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18:
  │   CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  │   from cryptography.hazmat.primitives.asymmetric.dsa import (
  │ 
  │ playbook: /home/artem/devops101/ansible/05-molecule/roles/wordpress/molecule/default/converge.yml
  └─ Return code: 0 ─────────────────────────────────────────────────────────────────
INFO     default ➜ syntax: Executed: Successful
INFO     Molecule executed 1 scenario (1 successful)

DETAILS                                                                        
default ➜ syntax: Executed: Successful

SCENARIO RECAP                                                                 
default                   : actions=1  successful=1  disabled=0  skipped=0  missing=0  failed=0

artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule/roles/wordpress$ cd
artem@DESKTOP-95C7VUU:~$ cd devops101/ansible/05-molecule/
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ ansible-playbook --syntax-check playbooks/
site.yml      teardown.yml  verify.yml    
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ ansible-playbook --syntax-check playbooks/site.yml 
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (

playbook: playbooks/site.yml
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ ansible-playbook --syntax-check playbooks/
site.yml      teardown.yml  verify.yml    
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ ansible-playbook --syntax-check playbooks/teardown.yml 
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (

playbook: playbooks/teardown.yml
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ ansible-playbook --syntax-check playbooks/verify.yml 
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (

playbook: playbooks/verify.yml
artem@DESKTOP-95C7VUU:~/devops101/ansible/05-molecule$ 