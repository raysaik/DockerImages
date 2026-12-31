# ---- Stage 1: build a statically linked bash ----
FROM alpine:3.20 AS bash-builder

ARG BASH_VERSION=5.2.37

RUN apk add --no-cache build-base curl bison

WORKDIR /src
# Fail the build if curl fails, not only if tar does
SHELL ["/bin/ash", "-o", "pipefail", "-c"]
RUN curl -fsSL "https://ftp.gnu.org/gnu/bash/bash-${BASH_VERSION}.tar.gz" | tar xz

WORKDIR /src/bash-${BASH_VERSION}
RUN ./configure \
        --enable-static-link \
        --without-bash-malloc \
        --disable-nls \
    && make -j"$(nproc)" \
    && strip bash \
    && cp bash /bash

# ---- Stage 2: minimal BusyBox image with bash added ----
FROM busybox:1.37

COPY --from=bash-builder /bash /bin/bash

WORKDIR /root

# Default to an interactive bash shell; override with any BusyBox command
CMD ["/bin/bash"]
