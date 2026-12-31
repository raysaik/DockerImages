# Nginx web server listening on port 8080
FROM nginx:1.30-alpine

# apk upgrade pulls in security fixes released after the base image was built;
# then replace the default server config with one that listens on 8080
RUN apk upgrade --no-cache \
    && rm /etc/nginx/conf.d/default.conf
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Static content
COPY html/ /usr/share/nginx/html/

EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD ["wget", "-qO", "/dev/null", "http://127.0.0.1:8080/"]

CMD ["nginx", "-g", "daemon off;"]
