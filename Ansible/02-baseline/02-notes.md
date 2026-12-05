1) 
artem@DESKTOP-95C7VUU:/mnt/c/Users/Artem/Desktop/devops101/Ansible$ ansible-playbook -i inventory.ini baseline.yml --ask-become-pass
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
BECOME password: 

PLAY [Configure system baseline for devteam] **************************************************

TASK [Gathering Facts] ************************************************************************
[WARNING]: Host 'localhost' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python interpreter could cause a different interpreter to be discovered. See https://docs.ansible.com/ansible-core/2.21/reference_appendices/interpreter_discovery.html for more information.
ok: [localhost]

TASK [Ensure devteam group exists] ************************************************************
changed: [localhost]

TASK [Ensure team users exist and belong to devteam] ******************************************
changed: [localhost] => (item=alice)
changed: [localhost] => (item=bob)

TASK [Ensure /srv/shared exists with setgid and root:devteam ownership] ***********************
changed: [localhost]

TASK [Ensure required packages are installed] *************************************************
changed: [localhost]

PLAY RECAP ************************************************************************************
localhost                  : ok=5    changed=4    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   


artem@DESKTOP-95C7VUU:/mnt/c/Users/Artem/Desktop/devops101/Ansible$ ansible-playbook -i inventory.ini baseline.yml --ask-become-pass
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
BECOME password: 

PLAY [Configure system baseline for devteam] **************************************************

TASK [Gathering Facts] ************************************************************************
[WARNING]: Host 'localhost' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python interpreter could cause a different interpreter to be discovered. See https://docs.ansible.com/ansible-core/2.21/reference_appendices/interpreter_discovery.html for more information.
ok: [localhost]

TASK [Ensure devteam group exists] ************************************************************
ok: [localhost]

TASK [Ensure team users exist and belong to devteam] ******************************************
ok: [localhost] => (item=alice)
ok: [localhost] => (item=bob)

TASK [Ensure /srv/shared exists with setgid and root:devteam ownership] ***********************
ok: [localhost]

TASK [Ensure required packages are installed] *************************************************
ok: [localhost]

PLAY RECAP ************************************************************************************
localhost                  : ok=5    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

2) 
artem@DESKTOP-95C7VUU:/mnt/c/Users/Artem/Desktop/devops101/Ansible$ ansible-playbook -i inventory.ini baseline.yml --check --diff -K
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
BECOME password: 

PLAY [Configure system baseline for devteam] **************************************************

TASK [Gathering Facts] ************************************************************************
[WARNING]: Host 'localhost' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python interpreter could cause a different interpreter to be discovered. See https://docs.ansible.com/ansible-core/2.21/reference_appendices/interpreter_discovery.html for more information.
ok: [localhost]

TASK [Ensure devteam group exists] ************************************************************
ok: [localhost]

TASK [Ensure team users exist and belong to devteam] ******************************************
ok: [localhost] => (item=alice)
ok: [localhost] => (item=bob)

TASK [Ensure /srv/shared exists with setgid and root:devteam ownership] ***********************
--- before
+++ after
@@ -1,4 +1,4 @@
 {
-    "mode": "0777",
+    "mode": "02770",
     "path": "/srv/shared"
 }

changed: [localhost]

TASK [Ensure required packages are installed] *************************************************
ok: [localhost]

TASK [Ensure Alice running commands on root] **************************************************
ok: [localhost]

PLAY RECAP ************************************************************************************
localhost                  : ok=6    changed=1    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0

3) 
artem@DESKTOP-95C7VUU:/mnt/c/Users/Artem/Desktop/devops101/Ansible$ ansible all -i inventory.in
i -a 'stat -c "%A %U:%G" /srv/shared'
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
[WARNING]: Host 'localhost' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python interpreter could cause a different interpreter to be discovered. See https://docs.ansible.com/ansible-core/2.21/reference_appendices/interpreter_discovery.html for more information.
localhost | CHANGED | rc=0 >>
drwxrws--- root:devteam
artem@DESKTOP-95C7VUU:/mnt/c/Users/Artem/Desktop/devops101/Ansible$ ansible-playbook -i inventory.ini baseline.yml --check --diff -K
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
BECOME password: 

PLAY [Configure system baseline for devteam] **************************************************

TASK [Gathering Facts] ************************************************************************
[WARNING]: Host 'localhost' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python interpreter could cause a different interpreter to be discovered. See https://docs.ansible.com/ansible-core/2.21/reference_appendices/interpreter_discovery.html for more information.
ok: [localhost]

TASK [Ensure devteam group exists] ************************************************************
ok: [localhost]

TASK [Ensure team users exist and belong to devteam] ******************************************
ok: [localhost] => (item=alice)
ok: [localhost] => (item=bob)

TASK [Ensure /srv/shared exists with setgid and root:devteam ownership] ***********************
ok: [localhost]

TASK [Ensure required packages are installed] *************************************************
ok: [localhost]

TASK [Ensure Alice running commands on root] **************************************************
ok: [localhost]

PLAY RECAP ************************************************************************************
localhost                  : ok=6    changed=0    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

4) 
artem@DESKTOP-95C7VUU:/mnt/c/Users/Artem/Desktop/devops101/Ansible$ ansible all -i inventory.ini -a
 'getfacl /srv/shared'
/home/artem/.local/share/pipx/venvs/ansible/lib/python3.12/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (
[WARNING]: Host 'localhost' is using the discovered Python interpreter at '/usr/bin/python3.12', but future installation of another Python interpreter could cause a different interpreter to be discovered. See https://docs.ansible.com/ansible-core/2.21/reference_appendices/interpreter_discovery.html for more information.
localhost | CHANGED | rc=0 >>
# file: srv/shared
# owner: root
# group: devteam
## flags: -s-
user::rwx
group::rwx
other::---
default:user::rwx
default:group::rwx
default:group:devteam:rwx
default:mask::rwx
default:other::---getfacl: Removing leading '/' from absolute path names