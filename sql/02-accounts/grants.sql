CREATE USER IF NOT EXISTS 'report_ro'@'localhost' IDENTIFIED BY '<redacted>';
GRANT SELECT ON example_db.* TO 'report_ro'@'localhost';
GRANT SELECT ON wordpress.* TO 'report_ro'@'localhost';

CREATE USER IF NOT EXISTS 'app_rw'@'localhost' IDENTIFIED BY '<redacted>';
GRANT SELECT, INSERT, UPDATE, DELETE ON example_db.* TO 'app_rw'@'localhost';

FLUSH PRIVILEGES;