1) 
vagrant@devops-lab:~/prometheus$ sudo ss -tulpn | grep -E ':(3000|9090|9100)'
tcp   LISTEN 0      4096          0.0.0.0:3000       0.0.0.0:*    users:(("docker-proxy",pid=13916,fd=8))               
tcp   LISTEN 0      4096          0.0.0.0:9100       0.0.0.0:*    users:(("docker-proxy",pid=11640,fd=8))               
tcp   LISTEN 0      4096             [::]:3000          [::]:*    users:(("docker-proxy",pid=13921,fd=8))               
tcp   LISTEN 0      4096             [::]:9100          [::]:*    users:(("docker-proxy",pid=11645,fd=8))               
vagrant@devops-lab:~/prometheus$ curl -s http://localhost:9100/metrics | head -30
# HELP go_gc_duration_seconds A summary of the wall-time pause (stop-the-world) duration in garbage collection cycles.
# TYPE go_gc_duration_seconds summary
go_gc_duration_seconds{quantile="0"} 0
go_gc_duration_seconds{quantile="0.25"} 0
go_gc_duration_seconds{quantile="0.5"} 0
go_gc_duration_seconds{quantile="0.75"} 0
go_gc_duration_seconds{quantile="1"} 0
go_gc_duration_seconds_sum 0
go_gc_duration_seconds_count 0
# HELP go_gc_gogc_percent Heap size target percentage configured by the user, otherwise 100. This value is set by the GOGC environment variable, and the runtime/debug.SetGCPercent function. Sourced from /gc/gogc:percent
# TYPE go_gc_gogc_percent gauge
go_gc_gogc_percent 100
# HELP go_gc_gomemlimit_bytes Go runtime memory limit configured by the user, otherwise math.MaxInt64. This value is set by the GOMEMLIMIT environment variable, and the runtime/debug.SetMemoryLimit function. Sourced from /gc/gomemlimit:bytes
# TYPE go_gc_gomemlimit_bytes gauge
go_gc_gomemlimit_bytes 9.223372036854776e+18
# HELP go_goroutines Number of goroutines that currently exist.
# TYPE go_goroutines gauge
go_goroutines 7
# HELP go_info Information about the Go environment.
# TYPE go_info gauge
go_info{version="go1.23.7"} 1
# HELP go_memstats_alloc_bytes Number of bytes allocated in heap and currently in use. Equals to /memory/classes/heap/objects:bytes.
# TYPE go_memstats_alloc_bytes gauge
go_memstats_alloc_bytes 890472
# HELP go_memstats_alloc_bytes_total Total number of bytes allocated in heap until now, even if released already. Equals to /gc/heap/allocs:bytes.
# TYPE go_memstats_alloc_bytes_total counter
go_memstats_alloc_bytes_total 890472
# HELP go_memstats_buck_hash_sys_bytes Number of bytes used by the profiling bucket hash table. Equals to /memory/classes/profiling/buckets:bytes.
# TYPE go_memstats_buck_hash_sys_bytes gauge
go_memstats_buck_hash_sys_bytes 1.445296e+06
vagrant@devops-lab:~/prometheus$ curl -s http://localhost:9100/metrics | grep -c '^node_'

603

2) 
1 node_memory_MemAvailable_bytes / 1024 / 1024 / 1024
значення близько 1.28 GiB free -m показує available 1313 MiB
це показує скільки доступної пам'яті є зараз у гібібайтах з урахуванням кешу та буферів   

2 100 * node_filesystem_avail_bytes{mountpoint="/"} / node_filesystem_size_bytes{mountpoint="/"}
значення близько 61.50 відсотка df -h / показує Use 36 відсотків і 19G вільно з 31G
це показує скільки вільного місця лишилося на кореневому розділі у відсотках   

3 100 - (avg(rate(node_cpu_seconds_total{mode="idle"}[5m])) * 100)
значення близько 50.61 відсотка за 5 хвилин top показує миттєво 95.5 id тобто близько 4.5 відсотка завантаження
це рахує середню зайнятість процесора за 5 хвилин через швидкість зростання часу простою idle   

4 node_load1
значення 0.08 uptime показує 0.10 top показує 0.08
це показує середнє навантаження на систему за 1 хвилину   

5 (time() - node_boot_time_seconds) / 3600
значення близько 1.78 години uptime і top показують up 1:47
це рахує скільки годин машина вже працює після старту  

node_cpu_seconds_total це лічильник counter який просто накопичує секунди з моменту ввімкнення машини
саме число нічого не говорить про поточне навантаження бо воно лише росте
rate за 5 хвилин показує швидкість зміни цього лічильника за секунду на проміжку 5 хвилин   

час процесора ділиться на багато режимів наприклад user system iowait idle
віднімаючи частку idle від 100 відсотків ми отримуємо всю активність процесора і нічого не губимо   

counter тільки росте і скидається лише при перезапуску наприклад node_cpu_seconds_total
gauge може і рости і падати наприклад node_memory_MemAvailable_bytes або node_load1

3) Завдання  було тяжкутим, коли прям вручну усе проробляєш, бо я зазвичай витягував метрики і під ці метрики ллм просив зробит json файлик

4) Алертинг налаштував і фото прикріпив. Pending period потрібен для того щоб зібрані метрики правильно відокремили проблему якщо, самий сервіс дає короткі поштовхи протягом хвилини чи пару секунд то це буде зайвий шум в якому не завжди буде ховатись проблема.

5) 
vagrant@devops-lab:~$ date -Is
2026-12-04T20:26:32+00:00
Тест навантаження CPU (loadgen.sh)
Запустив скрипт на пару хвилин (старт о 22:28, зупинка о 22:31). З усіх панелей зрушили тільки CPU та Load Average — оперативка не змінилась, бо awk просто крутить пустий цикл. Навантаження на CPU підскочило з 2% до ~50%, оскільки скрипт навантажив одне ядро з двох, а Load Average плавно підріс до 1.0. Графік зреагував не одразу, а десь через 15–30 секунд. Це через scrape_interval у 15 секунд і вікно [5m] у функції rate(), яке згладжує різкі стрибки по середньому значенню.   Тест навантаження пам'яті (stress-ng)
Запустив stress-ng на 60 секунд (з 22:36 до 22:37). Тут одразу різко впала вільна RAM на обсяг тесту, і після закінчення так само швидко повернулась назад (бо це звичайний gauge без усереднення за 5 хвилин). На графіку CPU теж був стрибок до ~55%: спочатку піднялись Busy System та Busy Iowait (ядро виділяло сторінки пам'яті і чіпало диск/кеш), а потім пік пішов у Busy User від роботи самого stress-ng.

6) 
Лог помилки:
prometheus-1  | time=2026-12-04T20:50:50.361Z level=ERROR source=main.go:638 msg="Error loading config (--config.file=/etc/prometheus/prometheus.yml)" file=/etc/prometheus/prometheus.yml err="parsing YAML file /etc/prometheus/prometheus.yml: yaml: unmarshal errors:\n  line 4: field scrape_configs not found in type config.plain"
Статус Контейнера виправленого:
vagrant@devops-lab:~/prometheus$ docker ps | grep 'prometheus-prometheus-1'
20bafa9166c3   prom/prometheus:v3.5.0      "/bin/prometheus --c…"   20 hours ago   Up 2 minutes    0.0.0.0:9090->9090/tcp, [::]:9090->9090/tcp       prometheus-prometheus-1