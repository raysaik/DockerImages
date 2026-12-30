## netutils

Alpine (`alpine:3.20`) with a small set of tools for debugging network issues.

| Tool              | Package          | Use it for                               |
|-------------------|------------------|------------------------------------------|
| `netstat`         | `net-tools`      | Listening ports, connections, routes     |
| `dig`, `nslookup` | `bind-tools`     | DNS lookups                              |
| `telnet`          | `busybox-extras` | Checking that a TCP port is reachable    |
| `curl`            | `curl`           | HTTP(S) requests, headers, timings       |
| `nc`              | `netcat-openbsd` | TCP/UDP port checks, throwaway listeners |
| `ip`, `ss`        | `iproute2`       | Interfaces, routes, neighbours, sockets  |
| `openssl`         | `openssl`        | TLS handshakes and certificate checks    |

The default command is `/bin/sh`.

**Build**
```bash
cd netutils
docker build -t netutiltwo .
```

**Run**
```bash
# Interactive shell
docker run -it --rm netutiltwo

# Run a single tool
docker run --rm netutiltwo dig +short example.com
docker run --rm netutiltwo nslookup example.com
docker run --rm netutiltwo curl -sI https://example.com
docker run -it --rm netutiltwo telnet example.com 80
docker run --rm netutiltwo nc -zv example.com 443
docker run --rm netutiltwo ip addr
docker run --rm netutiltwo ip route
docker run --rm netutiltwo ss -tln
```

**Debugging examples**
```bash
# Debug from inside a Docker network (DNS and connectivity between containers)
docker network create demo
docker run -d --name web --network demo nginx-8080
docker run --rm --network demo netutiltwo dig +short web
docker run --rm --network demo netutiltwo curl -s http://web:8080

# Share another container's network namespace: see its ports and reach its localhost
docker run --rm --network container:web netutiltwo netstat -tlnp
docker run --rm --network container:web netutiltwo curl -s http://127.0.0.1:8080

# Look at the host's network stack (Linux hosts only)
docker run --rm --network host netutiltwo netstat -tln

# Query a specific DNS server
docker run --rm netutiltwo dig @1.1.1.1 example.com

# Check a UDP port (DNS on 1.1.1.1)
docker run --rm netutiltwo nc -zvu 1.1.1.1 53

# Inspect a TLS certificate: subject, issuer and validity dates
docker run --rm netutiltwo sh -c \
  'openssl s_client -connect example.com:443 -servername example.com </dev/null 2>/dev/null \
   | openssl x509 -noout -subject -issuer -dates'
```

**Notes**
- `netstat -p` only shows process names for processes visible to the container;
  add `--pid container:web` as well to see the other container's process names.
