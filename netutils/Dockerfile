# Network debugging toolbox: netstat, dig, nslookup, telnet, curl, nc, ip, ss, openssl
FROM alpine:3.24

# net-tools      -> netstat (full version, replaces the BusyBox applet)
# bind-tools     -> dig, nslookup
# busybox-extras -> telnet
# curl           -> curl
# netcat-openbsd -> nc (full version, replaces the BusyBox applet)
# iproute2       -> ip, ss
# openssl        -> openssl
# apk upgrade pulls in security fixes released after the base image was built
RUN apk upgrade --no-cache \
    && apk add --no-cache \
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
