-- Запити для WordPress і shopdb.
-- Запускай кожну частину у вказаній базі й під потрібним користувачем.
-- Початкова частина shopdb містить DROP DATABASE і видаляє базу.
-- Не запускай її якщо треба зберегти дані. Це початковий приклад.

-- -------------------------------------------------------------------------
-- Початкові таблиці shopdb. Потрібен адміністратор або імпортний користувач.
-- Запускай цю частину тільки якщо хочеш створити shopdb заново.
-- -------------------------------------------------------------------------
DROP DATABASE IF EXISTS shopdb;
CREATE DATABASE shopdb CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE shopdb;

CREATE TABLE customers (
  customer_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE
);

CREATE TABLE products (
  product_id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(120) NOT NULL,
  price DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
  order_id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT NOT NULL,
  ordered_at DATETIME NOT NULL,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
  order_item_id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT NOT NULL,
  product_id INT NOT NULL,
  qty INT NOT NULL,
  unit_price DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id),
  FOREIGN KEY (product_id) REFERENCES products(product_id)
);

INSERT INTO customers (name,email) VALUES
 ('Ada Lovelace','ada@example.com'),
 ('Grace Hopper','grace@example.com'),
 ('Linus Torvalds','linus@example.com');

INSERT INTO products (name,price) VALUES
 ('Keyboard',49.90),
 ('Mouse',24.50),
 ('Monitor',199.00),
 ('USB-C Cable',9.99);

INSERT INTO orders (customer_id,ordered_at) VALUES
 (1,NOW()),
 (1,DATE_SUB(NOW(), INTERVAL 1 DAY)),
 (2,DATE_SUB(NOW(), INTERVAL 2 DAY));

INSERT INTO order_items (order_id,product_id,qty,unit_price) VALUES
 (1,1,1,49.90),
 (1,4,2,9.99),
 (2,3,1,199.00),
 (3,2,3,24.50);

-- Індекси для об’єднання таблиць.
CREATE INDEX ix_orders_customer_id ON orders(customer_id);
CREATE INDEX ix_order_items_order_id ON order_items(order_id);
CREATE INDEX ix_order_items_product_id ON order_items(product_id);

-- -------------------------------------------------------------------------
-- Завдання 1. Звіти WordPress. База wordpress користувач report_ro.
-- -------------------------------------------------------------------------
USE wordpress;

-- 1а. Опубліковані пости та імена авторів.
SELECT p.ID, p.post_title, u.display_name
FROM wp_posts AS p
INNER JOIN wp_users AS u ON p.post_author = u.ID
WHERE p.post_type = 'post'
  AND p.post_status = 'publish';

-- 1б. Кількість коментарів для кожного опублікованого поста.
SELECT p.ID, p.post_title, COUNT(c.comment_ID) AS comment_count
FROM wp_posts AS p
LEFT JOIN wp_comments AS c ON c.comment_post_ID = p.ID
WHERE p.post_type = 'post'
  AND p.post_status = 'publish'
GROUP BY p.ID, p.post_title;

-- -------------------------------------------------------------------------
-- Завдання 2. Емуляція FULL OUTER JOIN. База shopdb потрібен адміністратор.
-- CREATE та INSERT запускай один раз. SELECT можна запускати повторно.
-- -------------------------------------------------------------------------
USE shopdb;

CREATE TABLE newsletter (
  email VARCHAR(150) PRIMARY KEY
);

INSERT INTO newsletter VALUES
  ('ada@example.com'),
  ('someone@example.org');

-- У MySQL немає FULL OUTER JOIN. Об’єднуємо два LEFT JOIN і залишаємо
-- лише email без клієнта у другій частині запиту.
SELECT c.customer_id, c.name, c.email, n.email AS newsletter_email
FROM customers AS c
LEFT JOIN newsletter AS n ON n.email = c.email

UNION ALL

SELECT c.customer_id, c.name, c.email, n.email AS newsletter_email
FROM newsletter AS n
LEFT JOIN customers AS c ON c.email = n.email
WHERE c.customer_id IS NULL;

-- -------------------------------------------------------------------------
-- Завдання 3. Плани EXPLAIN. База wordpress.
-- -------------------------------------------------------------------------
USE wordpress;

EXPLAIN SELECT * FROM wp_posts WHERE post_author = 1;
EXPLAIN SELECT * FROM wp_posts WHERE post_title = 'Hello world!';

-- -------------------------------------------------------------------------
-- Завдання 4. Користувачі та ролі WordPress. База wordpress.
-- -------------------------------------------------------------------------
SELECT u.ID, u.user_login, u.display_name,
       um.meta_value AS capabilities
FROM wp_users AS u
JOIN wp_usermeta AS um ON um.user_id = u.ID
WHERE um.meta_key = 'wp_capabilities';
