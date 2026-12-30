# Network debugging toolbox: netstat, dig, nslookup, telnet, curl, nc, ip, ss, openssl
FROM alpine:3.20

# net-tools      -> netstat (full version, replaces the BusyBox applet)
# bind-tools     -> dig, nslookup
# busybox-extras -> telnet
# curl           -> curl
# netcat-openbsd -> nc (full version, replaces the BusyBox applet)
# iproute2       -> ip, ss
# openssl        -> openssl
RUN apk add --no-cache \
        net-tools \
        bind-tools \
        busybox-extras \
        curl \
        netcat-openbsd \
        iproute2 \
        openssl

WORKDIR /root

# Default to an interactive shell; override with any of the tools
CMD ["/bin/sh"]
