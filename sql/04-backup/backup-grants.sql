-- пароль для одноразового лабораторного інстансу
CREATE USER 'backup'@'localhost' IDENTIFIED BY 'bC*vo66:bb8eb}w6PFU}';

GRANT SELECT, SHOW VIEW, TRIGGER, EVENT, LOCK TABLES
ON wordpress.* TO 'backup'@'localhost';
