# SQL joins

Тут зібрані результати з WordPress і MySQL
Паролі сюди не додавав

## 1. WordPress

### 1а. Опубліковані пости й автори

Запит показує тільки опубліковані пости та імена їхніх авторів

| ID | post_title | display_name |
|---:|---|---|
| 1 | Hello world! | artem |
| 6 | test lab MySQL | artem |

### 1б. Кількість коментарів

LEFT JOIN залишає у списку пост навіть без коментарів
COUNT рахує коментарі а якщо їх немає покаже 0

| ID | post_title | comment_count |
|---:|---|---:|
| 1 | Hello world! | 3 |
| 6 | test lab MySQL | 1 |

## 2. Повне об'єднання таблиць

У newsletter додав два email
Запит показує клієнтів з обох таблиць і записи без пари

| customer_id | name | email | newsletter_email |
|---:|---|---|---|
| 1 | Ada Lovelace | ada@example.com | ada@example.com |
| 2 | Grace Hopper | grace@example.com | NULL |
| 3 | Linus Torvalds | linus@example.com | NULL |
| NULL | NULL | NULL | someone@example.org |

MySQL не має FULL OUTER JOIN тому об'єднав два LEFT JOIN через UNION ALL

## 3. EXPLAIN

### Пошук за автором

| type | possible_keys | key | key_len | ref | rows | filtered | Extra |
|---|---|---|---:|---|---:|---:|---|
| ref | post_author | post_author | 8 | const | 8 | 100.00 | NULL |

MySQL використав індекс post_author щоб знайти пости автора з ID 1

### Пошук за назвою поста

| type | possible_keys | key | key_len | ref | rows | filtered | Extra |
|---|---|---|---|---|---:|---:|---|
| ALL | NULL | NULL | NULL | NULL | 9 | 11.11 | Using where |

Для post_title немає індексу тому MySQL переглянув усю таблицю

## 4. Користувачі та ролі

Роль збережена у полі capabilities
У цьому форматі видно назви ролей administrator і subscriber

| ID | user_login | display_name | capabilities |
|---:|---|---|---|
| 1 | artem | artem | `a:1:{s:13:"administrator";b:1;}` |
| 2 | artem2 | artem 2 | `a:1:{s:10:"subscriber";b:1;}` |
