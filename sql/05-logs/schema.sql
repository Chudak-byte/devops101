CREATE DATABASE weblogs;

CREATE TABLE weblogs.requests (
  ts DATETIME,
  ip VARCHAR(64),
  method VARCHAR(10),
  path VARCHAR(2048),
  status SMALLINT,
  bytes INT
);

GRANT SELECT ON weblogs.requests TO 'report_ro'@'localhost';
