# HTTPbin

1. GET

```text
curl https://httpbin.org/get
"method": "GET"
"url": "https://httpbin.org/get"
```

2. POST

```text
curl -X POST https://httpbin.org/post -H "Content-Type: application/json" -d '{"name": "John", "age": 30}'
"method": "POST"
"json": {"age": 30, "name": "John"}
```

3. PUT

```text
curl -X PUT https://httpbin.org/put -d "sample data"
"method": "PUT"
"form": {"sample data": ""}
```

4. DELETE

```text
curl -X DELETE https://httpbin.org/delete
"method": "DELETE"
"url": "https://httpbin.org/delete"
```

5. Власний заголовок

```text
curl https://httpbin.org/get -H "X-MyHeader: 12345"
"X-Myheader": "12345"
```

6. Заголовки відповіді

```text
curl -I https://httpbin.org/get
HTTP/2 200
content-type: application/json
```

7. TLS через curl

```text
curl -vI https://httpbin.org/get 2>&1 | grep -E 'TLSv|subject:|subjectAltName|issuer:|expire date|SSL certificate verify'
TLSv1.3
SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384 / X25519 / id-ecPublicKey
subject: CN=httpbin.hbin02.postmanlabs.com
expire date: Feb  3 19:21:39 2027 GMT
subjectAltName: host "httpbin.org" matched cert's "httpbin.org"
issuer: C=US; O=Let's Encrypt; CN=YE2
SSL certificate verify ok
```

8. Сертифікат

```text
openssl s_client -connect httpbin.org:443 -servername httpbin.org </dev/null 2>/dev/null | openssl x509 -noout -dates -subject -issuer
notBefore=Nov  5 19:21:40 2026 GMT
notAfter=Feb  3 19:21:39 2027 GMT
subject=CN = httpbin.hbin02.postmanlabs.com
issuer=C = US, O = Let's Encrypt, CN = YE2
```

# Flask API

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
