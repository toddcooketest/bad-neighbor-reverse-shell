FROM alpine:3.19
RUN apk add --no-cache curl
COPY reverse-test.sh /reverse-test.sh
RUN chmod +x /reverse-test.sh
EXPOSE 8080
CMD ["/reverse-test.sh"]
