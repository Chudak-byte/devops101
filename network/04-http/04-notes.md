1. Vagrant

```text
vagrant up --provider=virtualbox
Bringing machine 'default' up with 'virtualbox' provider
Machine booted and ready
5000 (guest) => 5000 (host)
```

2. VM

```text
hostname
http-api-lab

IPv4 address for eth0: 10.0.2.15
```

3. Flask

```text
Successfully installed flask-3.1.3 werkzeug-3.1.9
```

4. Запуск

```text
/opt/http-api-venv/bin/python app.py
 * Serving Flask app 'app'
 * Debug mode: off
 * Running on all addresses (0.0.0.0)
 * Running on http://127.0.0.1:5000
 * Running on http://10.0.2.15:5000
```

5. GET /items

```text
curl -i http://127.0.0.1:5000/items
HTTP/1.1 200 OK
[{"id":1,"name":"Item 1"},{"id":2,"name":"Item 2"}]
```

6. POST /items

```text
curl -i -X POST http://127.0.0.1:5000/items \
  -H 'Content-Type: application/json' \
  -d '{"name":"Item 3"}'
HTTP/1.1 201 CREATED
{"id":3,"name":"Item 3"}
```

7. PUT /items/3

```text
curl -i -X PUT http://127.0.0.1:5000/items/3 \
  -H 'Content-Type: application/json' \
  -d '{"name":"Updated item"}'
HTTP/1.1 200 OK
{"id":3,"name":"Updated item"}
```

8. DELETE /items/3

```text
curl -i -X DELETE http://127.0.0.1:5000/items/3
HTTP/1.1 200 OK
{"message":"Item 3 deleted"}
```

9. GET /items

```text
curl -i http://127.0.0.1:5000/items
HTTP/1.1 200 OK
[{"id":1,"name":"Item 1"},{"id":2,"name":"Item 2"}]
```

10. Маршрути

```text
GET    /items
POST   /items
PUT    /items/<item_id>
DELETE /items/<item_id>
```
