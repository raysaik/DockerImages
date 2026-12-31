# Prettify JSON files in place using jq
FROM alpine:3.24

# apk upgrade pulls in security fixes released after the base image was built
RUN apk upgrade --no-cache \
    && apk add --no-cache jq

COPY prettify.sh /usr/local/bin/prettify
RUN chmod +x /usr/local/bin/prettify

WORKDIR /data

ENTRYPOINT ["prettify"]
CMD ["input.json"]
