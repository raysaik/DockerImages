## nginx

Nginx (`nginx:1.27-alpine`) configured to listen on **port 8080**.

**Files**
- `nginx/Dockerfile` – image definition (includes a health check)
- `nginx/nginx.conf` – server config listening on 8080
- `nginx/html/` – static content served from `/usr/share/nginx/html`

**Build**
```bash
cd nginx
docker build -t nginx-8080 .
```

**Run**
```bash
docker run -d --name nginx-8080 -p 8080:8080 nginx-8080
curl http://localhost:8080
```

**Serve your own content** (without rebuilding)
```bash
docker run -d --name nginx-8080 -p 8080:8080 \
  -v "$(pwd)/html:/usr/share/nginx/html:ro" nginx-8080
```

**Stop / remove**
```bash
docker stop nginx-8080 && docker rm nginx-8080
```

---