FROM alpine
RUN apk add curl
COPY count.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/count.sh
CMD ["count.sh"]
