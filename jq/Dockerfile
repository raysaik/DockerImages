# Prettify JSON files in place using jq
FROM alpine:3.20

RUN apk add --no-cache jq

COPY prettify.sh /usr/local/bin/prettify
RUN chmod +x /usr/local/bin/prettify

WORKDIR /data

ENTRYPOINT ["prettify"]
CMD ["input.json"]
