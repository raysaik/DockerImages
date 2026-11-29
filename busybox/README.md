
## busybox

Minimal BusyBox (`busybox:1.37`) image with **bash** added through a multi-stage build:

1. **Builder stage** (`alpine:3.20`) compiles bash from GNU source as a statically linked binary.
2. **Final stage** (`busybox:1.37`) copies only that binary to `/bin/bash`.

The default command is `/bin/bash`.

**Build**
```bash
cd busybox
docker build -t busybox-util .

# Build a different bash version
docker build --build-arg BASH_VERSION=5.2.32 -t busybox-util .
```

**Run**
```bash
# Interactive bash shell
docker run -it --rm busybox-util

# Run a single command
docker run --rm busybox-util bash -c 'echo $BASH_VERSION'
docker run --rm busybox-util ls -la /

# Use BusyBox's plain sh
docker run -it --rm busybox-util sh
```

**Debugging examples**
```bash
# Fetch the nginx page from another container on the same network
docker network create demo
docker run -d --name web --network demo nginx-8080
docker run --rm --network demo busybox-util wget -qO- http://web:8080

# Inspect a volume
docker run -it --rm -v my-volume:/data busybox-util
```