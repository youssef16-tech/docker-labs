FROM alpine
RUN apk add curl
COPY count404.sh /usr/local/bin/
