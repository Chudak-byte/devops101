1) 
vagrant@devops-lab:~$ sudo systemctl daemon-reload
vagrant@devops-lab:~$ sudo systemctl enable --now heartbeat.service
Created symlink /etc/systemd/system/multi-user.target.wants/heartbeat.service → /etc/systemd/system/heartbeat.service.
vagrant@devops-lab:~$ systemctl status heartbeat.service
● heartbeat.service - Heartbeat monitoring background service
     Loaded: loaded (/etc/systemd/system/heartbeat.service; enabled; preset: enabled)
     Active: active (running) since Thu 2026-12-03 15:02:50 UTC; 4s ago
   Main PID: 18324 (heartbeat.sh)
      Tasks: 2 (limit: 2264)
     Memory: 556.0K (peak: 1.5M)
        CPU: 31ms
     CGroup: /system.slice/heartbeat.service
             ├─18324 /bin/bash /usr/local/bin/heartbeat.sh
             └─18327 sleep 10

Dec 03 15:02:50 devops-lab systemd[1]: Started heartbeat.service - Heartbeat monitoring background service.
Dec 03 15:02:50 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:02:50+00:00 pid=18324 user=vagrant
vagrant@devops-lab:~$ journalctl -u heartbeat.service -n 20 --no-pager

Dec 03 15:02:50 devops-lab systemd[1]: Started heartbeat.service - Heartbeat monitoring background service.
Dec 03 15:02:50 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:02:50+00:00 pid=18324 user=vagrant

2) 
vagrant@devops-lab:~$ systemctl status heartbeat.service
● heartbeat.service - Heartbeat monitoring background service
     Loaded: loaded (/etc/systemd/system/heartbeat.service; enabled; preset: enabled)
     Active: active (running) since Thu 2026-12-03 15:05:42 UTC; 14s ago
   Main PID: 18395 (heartbeat.sh)
      Tasks: 2 (limit: 2264)
     Memory: 568.0K (peak: 1.5M)
        CPU: 49ms
     CGroup: /system.slice/heartbeat.service
             ├─18395 /bin/bash /usr/local/bin/heartbeat.sh
             └─18401 sleep 10

Dec 03 15:05:37 devops-lab systemd[1]: heartbeat.service: Failed with result 'signal'.
Dec 03 15:05:42 devops-lab systemd[1]: heartbeat.service: Scheduled restart job, restart counter is at 1.
Dec 03 15:05:42 devops-lab systemd[1]: Started heartbeat.service - Heartbeat monitoring background service.
Dec 03 15:05:42 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:05:42+00:00 pid=18395 user=vagrant
Dec 03 15:05:52 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:05:52+00:00 pid=18395 user=vagrant
vagrant@devops-lab:~$ journalctl -u heartbeat.service -n 30 --no-pager

Dec 03 15:02:50 devops-lab systemd[1]: Started heartbeat.service - Heartbeat monitoring background service.
Dec 03 15:02:50 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:02:50+00:00 pid=18324 user=vagrant
Dec 03 15:03:00 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:03:00+00:00 pid=18324 user=vagrant
Dec 03 15:03:10 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:03:10+00:00 pid=18324 user=vagrant
Dec 03 15:03:20 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:03:20+00:00 pid=18324 user=vagrant
Dec 03 15:03:30 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:03:30+00:00 pid=18324 user=vagrant
Dec 03 15:03:40 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:03:40+00:00 pid=18324 user=vagrant
Dec 03 15:03:50 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:03:50+00:00 pid=18324 user=vagrant
Dec 03 15:04:00 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:04:00+00:00 pid=18324 user=vagrant
Dec 03 15:04:10 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:04:10+00:00 pid=18324 user=vagrant
Dec 03 15:04:20 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:04:20+00:00 pid=18324 user=vagrant
Dec 03 15:04:30 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:04:30+00:00 pid=18324 user=vagrant
Dec 03 15:04:40 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:04:40+00:00 pid=18324 user=vagrant
Dec 03 15:04:50 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:04:50+00:00 pid=18324 user=vagrant
Dec 03 15:05:00 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:05:00+00:00 pid=18324 user=vagrant
Dec 03 15:05:10 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:05:10+00:00 pid=18324 user=vagrant
Dec 03 15:05:20 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:05:20+00:00 pid=18324 user=vagrant
Dec 03 15:05:30 devops-lab heartbeat.sh[18324]: heartbeat 2026-12-03T15:05:30+00:00 pid=18324 user=vagrant
Dec 03 15:05:37 devops-lab systemd[1]: heartbeat.service: Main process exited, code=killed, status=9/KILL
Dec 03 15:05:37 devops-lab systemd[1]: heartbeat.service: Failed with result 'signal'.
Dec 03 15:05:42 devops-lab systemd[1]: heartbeat.service: Scheduled restart job, restart counter is at 1.
Dec 03 15:05:42 devops-lab systemd[1]: Started heartbeat.service - Heartbeat monitoring background service.
Dec 03 15:05:42 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:05:42+00:00 pid=18395 user=vagrant
Dec 03 15:05:52 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:05:52+00:00 pid=18395 user=vagrant
Dec 03 15:06:02 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:06:02+00:00 pid=18395 user=vagrant

3) 
Dec 03 15:07:16 devops-lab systemd[1]: heartbeat.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
Dec 03 15:07:22 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:07:22+00:00 pid=18395 user=vagrant
Dec 03 15:07:32 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:07:32+00:00 pid=18395 user=vagrant
Dec 03 15:07:42 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:07:42+00:00 pid=18395 user=vagrant
Dec 03 15:07:52 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:07:52+00:00 pid=18395 user=vagrant
Dec 03 15:08:02 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:08:02+00:00 pid=18395 user=vagrant
Dec 03 15:08:12 devops-lab heartbeat.sh[18395]: heartbeat 2026-12-03T15:08:12+00:00 pid=18395 user=vagrant
vagrant@devops-lab:~$ systemctl is-failed heartbeat.service

active
vagrant@devops-lab:~$ sudo vim /etc/systemd/system/heartbeat.service
vagrant@devops-lab:~$ sudo systemctl daemon-reload
vagrant@devops-lab:~$ sudo systemctl reset-failed heartbeat.service   
vagrant@devops-lab:~$ sudo systemctl restart heartbeat.service
Failed to restart heartbeat.service: Unit heartbeat.service has a bad unit file setting.
See system logs and 'systemctl status heartbeat.service' for details.
vagrant@devops-lab:~$ sleep 20
vagrant@devops-lab:~$ systemctl status heartbeat.service
● heartbeat.service - Heartbeat monitoring background service
     Loaded: bad-setting (Reason: Unit heartbeat.service has a bad unit file setting.)

- Який рядок надрукував systemd і де справжня причина: у виводі status рядок Loaded залишається loaded (бо синтаксис самого юніта правильний), а справжня причина в рядку Process / логах: (code=exited, status=203/EXEC) — помилка 203/EXEC означає, що файл за вказаним шляхом не знайдено або його неможливо виконати. А в рядку Active: failed (Result: start-limit-hit) видно вже фінальний результат, коли вичерпався ліміт спроб.
- Чому без наших лімітів не здався і які два налаштування це визначають: за замовчуванням у systemd діє ліміт 5 запусків за 10 секунд, а з нашою затримкою RestartSec=5 у це 10-секундне вікно встигало потрапити максимум 2 спроби, тому лічильник не досягав ліміту і крутився вічно. Коли додали StartLimitIntervalSec=60 і StartLimitBurst=3. вийшло 3 спроби запуску у межах 60 секунд, після чого systemd зупинився.
- Що робить systemctl reset-failed heartbeat.service і коли потрібен: скидає статус failed та обнуляє лічильник невдалих запусків юніта. Потрібен одразу після виправлення помилки в конфігу/скрипті (разом із daemon-reload), бо інакше systemd не дасть запустити сервіс через активне блокування start-limit-hit.

vagrant@devops-lab:~$ sudo vim /etc/systemd/system/heartbeat.service
vagrant@devops-lab:~$ sudo systemctl daemon-reload
vagrant@devops-lab:~$ sudo systemctl reset-failed heartbeat.service   
vagrant@devops-lab:~$ sudo systemctl restart heartbeat.service
vagrant@devops-lab:~$ systemctl status heartbeat.service
● heartbeat.service - Heartbeat monitoring background service
     Loaded: loaded (/etc/systemd/system/heartbeat.service; enabled; preset: enabled)
     Active: active (running) since Thu 2026-12-03 15:48:19 UTC; 2s ago
   Main PID: 19655 (heartbeat.sh)
      Tasks: 2 (limit: 2264)
     Memory: 564.0K (peak: 784.0K)
        CPU: 23ms
     CGroup: /system.slice/heartbeat.service
             ├─19655 /bin/bash /usr/local/bin/heartbeat.sh
             └─19658 sleep 10

Dec 03 15:48:19 devops-lab systemd[1]: Started heartbeat.service - Heartbeat monitoring background service.
Dec 03 15:48:19 devops-lab heartbeat.sh[19655]: heartbeat 2026-12-03T15:48:19+00:00 pid=19655 user=vagrant

4) 
Netid   State    Recv-Q    Send-Q        Local Address:Port        Peer Address:Port   Process                                                     
udp     UNCONN   0         0                127.0.0.54:53               0.0.0.0:*       users:(("systemd-resolve",pid=15642,fd=16))                
udp     UNCONN   0         0             127.0.0.53%lo:53               0.0.0.0:*       users:(("systemd-resolve",pid=15642,fd=14))                
udp     UNCONN   0         0            10.0.2.15%eth0:68               0.0.0.0:*       users:(("systemd-network",pid=15679,fd=25))                
tcp     LISTEN   0         4096                0.0.0.0:22               0.0.0.0:*       users:(("sshd",pid=15651,fd=3),("systemd",pid=1,fd=124))   
tcp     LISTEN   0         151               127.0.0.1:3306             0.0.0.0:*       users:(("mysqld",pid=13495,fd=25))                         
tcp     LISTEN   0         4096             127.0.0.54:53               0.0.0.0:*       users:(("systemd-resolve",pid=15642,fd=17))                
tcp     LISTEN   0         70                127.0.0.1:33060            0.0.0.0:*       users:(("mysqld",pid=13495,fd=21))                         
tcp     LISTEN   0         4096          127.0.0.53%lo:53               0.0.0.0:*       users:(("systemd-resolve",pid=15642,fd=15))                
tcp     LISTEN   0         4096                   [::]:22                  [::]:*       users:(("sshd",pid=15651,fd=4),("systemd",pid=1,fd=126))   
tcp     LISTEN   0         511                       *:80                     *:*       users:(("apache2",pid=16283,fd=4),("apache2",pid=16282,fd=4),("apache2",pid=16281,fd=4),("apache2",pid=16280,fd=4),("apache2",pid=16279,fd=4),("apache2",pid=16259,fd=4))

COMMAND     PID            USER   FD   TYPE DEVICE SIZE/OFF NODE NAME
systemd       1            root  124u  IPv4   7215      0t0  TCP *:22 (LISTEN)
systemd       1            root  126u  IPv6   7219      0t0  TCP *:22 (LISTEN)
mysqld    13495           mysql   21u  IPv4  26941      0t0  TCP 127.0.0.1:33060 (LISTEN)
mysqld    13495           mysql   25u  IPv4  26943      0t0  TCP 127.0.0.1:3306 (LISTEN)
systemd-r 15642 systemd-resolve   15u  IPv4  31946      0t0  TCP 127.0.0.53:53 (LISTEN)
systemd-r 15642 systemd-resolve   17u  IPv4  31948      0t0  TCP 127.0.0.54:53 (LISTEN)
sshd      15651            root    3u  IPv4   7215      0t0  TCP *:22 (LISTEN)
sshd      15651            root    4u  IPv6   7219      0t0  TCP *:22 (LISTEN)
apache2   16259            root    4u  IPv6  39112      0t0  TCP *:80 (LISTEN)
apache2   16279        www-data    4u  IPv6  39112      0t0  TCP *:80 (LISTEN)
apache2   16280        www-data    4u  IPv6  39112      0t0  TCP *:80 (LISTEN)
apache2   16281        www-data    4u  IPv6  39112      0t0  TCP *:80 (LISTEN)
apache2   16282        www-data    4u  IPv6  39112      0t0  TCP *:80 (LISTEN)
apache2   16283        www-data    4u  IPv6  39112      0t0  TCP *:80 (LISTEN)

Портом :80 володіє веб застосунок а :3306 бд
Веб сервіс вказаний 0.0.0.0:80 він відкритий у світ для усіх мереж, а бд з міркувань безпеки має бути закрита для світу і доступна тільки для локального сервера. А різниця між протоколом 3306 та 33060 у тому що перший це стандартний протокол MySQL через нього працюють усі звичайні інструменти, а другий це новий протокол який дозволяє працювати з бд як із NoSQL сховищем(Про другий протокол не знав).

Зникли обидва порти при виконанні ss при вході на веб сторінку відбиває по коду 500. Так відповідає сам веб-сервіс він хоч і працює але він надсилає запит в бд і не отримує відповідь.
 
Усі сервіси між собою погоджуються показують одні і тіж айді та сервіс апачі від рута. Таке напевне дуже рідко може бути щоб вони були не згодні один з одним
vagrant@devops-lab:~$ sudo lsof -i :80
COMMAND  PID     USER   FD   TYPE DEVICE SIZE/OFF NODE NAME
apache2 1032     root    4u  IPv6  24819      0t0  TCP *:http (LISTEN)
apache2 1035 www-data    4u  IPv6  24819      0t0  TCP *:http (LISTEN)
apache2 1036 www-data    4u  IPv6  24819      0t0  TCP *:http (LISTEN)
apache2 1037 www-data    4u  IPv6  24819      0t0  TCP *:http (LISTEN)
apache2 1038 www-data    4u  IPv6  24819      0t0  TCP *:http (LISTEN)
apache2 1039 www-data    4u  IPv6  24819      0t0  TCP *:http (LISTEN)

vagrant@devops-lab:~$ sudo fuser 80/tcp
80/tcp:               1032  1035  1036  1037  1038  1039

6) 
vagrant@devops-lab:~$ tail /dev/zero
Killed
vagrant@devops-lab:~$ sudo dmesg -T | grep -i -E 'oom|killed process'
[Thu Dec  3 18:04:12 2026] sshd invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
[Thu Dec  3 18:04:12 2026]  oom_kill_process+0x118/0x280
[Thu Dec  3 18:04:12 2026]  ? oom_evaluate_task+0x143/0x1e0
[Thu Dec  3 18:04:12 2026]  __alloc_pages_may_oom+0x10c/0x1d0
[Thu Dec  3 18:04:12 2026] [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
[Thu Dec  3 18:04:12 2026] oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/user.slice/user-1000.slice/session-89.scope,task=tail,pid=22690,uid=1000
[Thu Dec  3 18:04:12 2026] Out of memory: Killed process 22690 (tail) total-vm:1424624kB, anon-rss:1419008kB, file-rss:1536kB, shmem-rss:0kB, UID:1000 pgtables:2832kB oom_score_adj:0
vagrant@devops-lab:~$ sudo journalctl -k | grep -i oom
Dec 03 18:04:13 devops-lab kernel: sshd invoked oom-killer: gfp_mask=0x140cca(GFP_HIGHUSER_MOVABLE|__GFP_COMP), order=0, oom_score_adj=0
Dec 03 18:04:13 devops-lab kernel:  oom_kill_process+0x118/0x280
Dec 03 18:04:13 devops-lab kernel:  ? oom_evaluate_task+0x143/0x1e0
Dec 03 18:04:13 devops-lab kernel:  __alloc_pages_may_oom+0x10c/0x1d0
Dec 03 18:04:13 devops-lab kernel: [  pid  ]   uid  tgid total_vm      rss rss_anon rss_file rss_shmem pgtables_bytes swapents oom_score_adj name
Dec 03 18:04:13 devops-lab kernel: oom-kill:constraint=CONSTRAINT_NONE,nodemask=(null),cpuset=/,mems_allowed=0,global_oom,task_memcg=/user.slice/user-1000.slice/session-89.scope,task=tail,pid=22690,uid=1000
Dec 03 18:04:13 devops-lab kernel: Out of memory: Killed process 22690 (tail) total-vm:1424624kB, anon-rss:1419008kB, file-rss:1536kB, shmem-rss:0kB, UID:1000 pgtables:2832kB oom_score_adj:0
vagrant@devops-lab:~$ systemctl status apache2 mysql --no-pager 
● apache2.service - The Apache HTTP Server
     Loaded: loaded (/usr/lib/systemd/system/apache2.service; disabled; preset: enabled)
     Active: active (running) since Wed 2026-12-02 20:21:34 UTC; 21h ago
       Docs: https://httpd.apache.org/docs/2.4/
   Main PID: 16259 (apache2)
      Tasks: 6 (limit: 2264)
     Memory: 15.6M (peak: 29.5M swap: 0B swap peak: 2.7M)
        CPU: 4.571s
     CGroup: /system.slice/apache2.service
             ├─16259 /usr/sbin/apache2 -k start
             ├─16279 /usr/sbin/apache2 -k start
             ├─16280 /usr/sbin/apache2 -k start
             ├─16281 /usr/sbin/apache2 -k start
             ├─16282 /usr/sbin/apache2 -k start
             └─16283 /usr/sbin/apache2 -k start

Dec 02 20:21:34 devops-lab systemd[1]: Starting apache2.service - The Apache HTTP Server...
Dec 02 20:21:34 devops-lab apachectl[16258]: AH00558: apache2: Could not reliably determine the server's fully qualified … message
Dec 02 20:21:34 devops-lab systemd[1]: Started apache2.service - The Apache HTTP Server.
Dec 02 20:21:52 devops-lab systemd[1]: Reloading apache2.service - The Apache HTTP Server...
Dec 02 20:21:52 devops-lab apachectl[16277]: AH00558: apache2: Could not reliably determine the server's fully qualified … message
Dec 02 20:21:52 devops-lab systemd[1]: Reloaded apache2.service - The Apache HTTP Server.

● mysql.service - MySQL Community Server
     Loaded: loaded (/usr/lib/systemd/system/mysql.service; enabled; preset: enabled)
     Active: active (running) since Wed 2026-12-02 19:37:48 UTC; 22h ago
   Main PID: 13495 (mysqld)
     Status: "Server is operational"
      Tasks: 37 (limit: 2264)
     Memory: 353.4M (peak: 377.6M swap: 0B swap peak: 342.5M)
        CPU: 11min 53.852s
     CGroup: /system.slice/mysql.service
             └─13495 /usr/sbin/mysqld

Dec 02 19:37:46 devops-lab systemd[1]: Starting mysql.service - MySQL Community Server...
Dec 02 19:37:48 devops-lab systemd[1]: Started mysql.service - MySQL Community Server.
Hint: Some lines were ellipsized, use -l to show in full.

7) 
uptime дивлюсь навантаження load average за 1 5 і 15 хвилин якщо цифри вищі за кількість ядер іду далі

htop дивлюсь хто саме жере процесор або пам'ять і чи немає процесів у статусі D якщо навантаження йде в диск перевіряю його

free -m дивлюсь колонку available якщо вільної оперативки майже немає і росте swap шукаю процес який з'їв пам'ять

df -h і df -i дивлюсь чи не закінчилось місце на диску або іноди якщо забито на 100 відсотків шукаю великі файли через du -sh /*

iostat -xz 1 3 дивлюсь чи не перевантажений диск якщо util під 100 відсотків значить проблема в повільному вводі виводі

journalctl -p err -b і sudo dmesg -T | tail дивлюсь останні помилки сервісів та ядра чи не вбив OOM killer потрібний процес і чи немає збоїв заліза

8) 
Ззовні сайт не відкрився і відвалився по таймауту
vagrant@devops-lab:~$ sudo ufw deny 80/tcp
vagrant@devops-lab:~$ curl -m 5 -s -o /dev/null -w '%{http_code}\n' http://localhost/wp-login.php
200 з середини показує що все працює так як локальне з'єднання обходить правила файрволу.

vagrant@devops-lab:~$ sudo ufw delete deny 80/tcp && sudo ufw allow 80/tcp
Rule deleted
Rule deleted (v6)
Rule added
Rule added (v6)
vagrant@devops-lab:~$ curl -m 5 -s -o /dev/null -w '%{http_code}\n' http://localhost/wp-login.php
200