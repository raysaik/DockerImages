# dockerImages
My compiled docker images

## Images

| Directory  | Image          | Description                                              |
|------------|----------------|----------------------------------------------------------|
| `nginx/`   | `nginx-8080`   | Nginx web server serving static files on port 8080       |
| `busybox/` | `busybox-util` | BusyBox utility container with a statically linked bash  |
| `jq/`      | `json-prettify`| Prettifies JSON files in place or validates them with jq |
| `netutils/`| `netutiltwo`   | Network debugging tools: netstat, dig, nslookup, telnet, curl, nc, ip, ss, openssl |

Each directory has its own `README.md` with build and run instructions.

## Quick start

```bash
# nginx on http://localhost:8080
docker build -t nginx-8080 nginx/
docker run -d --name nginx-8080 -p 8080:8080 nginx-8080

# BusyBox with bash
docker build -t busybox-util busybox/
docker run -it --rm busybox-util

# Validate / prettify JSON in the current directory
docker build -t json-prettify jq/
docker run --rm -v "$(pwd):/data" json-prettify --check data.json
docker run --rm -v "$(pwd):/data" json-prettify data.json

# Network debugging tools
docker build -t netutiltwo netutils/
docker run -it --rm netutiltwo
```
