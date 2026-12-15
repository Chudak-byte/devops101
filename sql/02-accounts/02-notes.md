1) 
ubuntu@ip-172-31-16-35:~$ mysql -u report_ro -p
Enter password: 
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 13
Server version: 8.4.13-0ubuntu0.26.04.1 (Ubuntu)

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> SELECT COUNT(*) FROM example_db.users;
+----------+
| COUNT(*) |
+----------+
|        2 |
+----------+
1 row in set (0.01 sec)

mysql> INSERT INTO example_db.users (username, email) VALUES ('test', 'test@example.com');
ERROR 1142 (42000): INSERT command denied to user 'report_ro'@'localhost' for table 'users'
mysql> ^DBye
ubuntu@ip-172-31-16-35:~$ mysql -u app_rw -p
Enter password: 
Welcome to the MySQL monitor.  Commands end with ; or \g.
Your MySQL connection id is 14
Server version: 8.4.13-0ubuntu0.26.04.1 (Ubuntu)

Copyright (c) 2000, 2026, Oracle and/or its affiliates.

Oracle is a registered trademark of Oracle Corporation and/or its
affiliates. Other names may be trademarks of their respective
owners.

Type 'help;' or '\h' for help. Type '\c' to clear the current input statement.

mysql> SELECT COUNT(*) FROM example_db.users;
+----------+
| COUNT(*) |
+----------+
|        2 |
+----------+
1 row in set (0.01 sec)

mysql> DROP TABLE example_db.users;
ERROR 1142 (42000): DROP command denied to user 'app_rw'@'localhost' for table 'users'
mysql> 

2) 
ubuntu@ip-172-31-16-35:~$ vim migrations/001_add_last_login.up.sql 
ubuntu@ip-172-31-16-35:~$ vim migrations/001_add_last_login.down.sql 
ubuntu@ip-172-31-16-35:~$ sudo mysql example_db < migrations/001_add_last_login.up.sql
ERROR 1060 (42S21) at line 2: Duplicate column name 'last_login'
ubuntu@ip-172-31-16-35:~$ sudo mysql example_db -e 'DESCRIBE users'
+------------+--------------+------+-----+-------------------+-------------------+
| Field      | Type         | Null | Key | Default           | Extra             |
+------------+--------------+------+-----+-------------------+-------------------+
| id         | int          | NO   | PRI | NULL              | auto_increment    |
| username   | varchar(50)  | NO   |     | NULL              |                   |
| email      | varchar(255) | YES  |     | NULL              |                   |
| created_at | timestamp    | YES  |     | CURRENT_TIMESTAMP | DEFAULT_GENERATED |
| last_login | datetime     | YES  |     | NULL              |                   |
+------------+--------------+------+-----+-------------------+-------------------+
ubuntu@ip-172-31-16-35:~$ sudo mysql example_db < migrations/001_add_last_login.down.sql
ubuntu@ip-172-31-16-35:~$ sudo mysql example_db -e 'DESCRIBE users; SELECT COUNT(*) FROM users'

+------------+--------------+------+-----+-------------------+-------------------+
| Field      | Type         | Null | Key | Default           | Extra             |
+------------+--------------+------+-----+-------------------+-------------------+
| id         | int          | NO   | PRI | NULL              | auto_increment    |
| username   | varchar(50)  | NO   |     | NULL              |                   |
| email      | varchar(255) | YES  |     | NULL              |                   |
| created_at | timestamp    | YES  |     | CURRENT_TIMESTAMP | DEFAULT_GENERATED |
+------------+--------------+------+-----+-------------------+-------------------+
+----------+
| COUNT(*) |
+----------+
|        2 |
+----------+
ubuntu@ip-172-31-16-35:~$ 

3) 
root@ip-172-31-16-35:~# sudo mysql -e "SHOW GRANTS FOR 'wordpress'@'localhost'"
+--------------------------------------------------------------------------------------------------------------------------+
| Grants for wordpress@localhost                                                                                           |
+--------------------------------------------------------------------------------------------------------------------------+
| GRANT USAGE ON *.* TO `wordpress`@`localhost`                                                                            |
| GRANT SELECT, INSERT, UPDATE, DELETE, CREATE, DROP, REFERENCES, INDEX, ALTER ON `wordpress`.* TO `wordpress`@`localhost` |
+--------------------------------------------------------------------------------------------------------------------------+
root@ip-172-31-16-35:~# ip a
1: lo: <LOOPBACK,UP,LOWER_UP> mtu 65536 qdisc noqueue state UNKNOWN group default qlen 1000
    link/loopback 00:00:00:00:00:00 brd 00:00:00:00:00:00
    inet 127.0.0.1/8 scope host lo
       valid_lft forever preferred_lft forever
    inet6 ::1/128 scope host noprefixroute 
       valid_lft forever preferred_lft forever
2: ens5: <BROADCAST,MULTICAST,UP,LOWER_UP> mtu 9001 qdisc mq state UP group default qlen 1000
    link/ether 0a:ff:cf:60:90:6b brd ff:ff:ff:ff:ff:ff
    altname enp0s5
    altname enx0affcf60906b
    inet 172.31.16.35/20 metric 100 brd 172.31.31.255 scope global dynamic ens5
       valid_lft 2213sec preferred_lft 2213sec
    inet6 fe80::8ff:cfff:fe60:906b/64 scope link proto kernel_ll 
       valid_lft forever preferred_lft forever
root@ip-172-31-16-35:~# vim /etc/mysql/
conf.d/          debian.cnf       mariadb.conf.d/  my.cnf.fallback  mysql.conf.d/    
debian-start     mariadb.cnf      my.cnf           mysql.cnf        
root@ip-172-31-16-35:~# vim /etc/mysql/mysql.conf.d/mysql
mysql.cnf   mysqld.cnf  
root@ip-172-31-16-35:~# vim /etc/mysql/mysql.conf.d/mysqld.cnf 
root@ip-172-31-16-35:~# systemctl restart mysql
root@ip-172-31-16-35:~# ss -ltn | grep ':3306'
LISTEN 0      151     172.31.16.35:3306       0.0.0.0:*   
LISTEN 0      70         127.0.0.1:33060      0.0.0.0:*   
root@ip-172-31-16-35:~# 