FROM alpine:latest

RUN apk add --no-cache unbound

COPY dns/unbound.conf /etc/unbound/unbound.conf

EXPOSE 5335/udp
EXPOSE 5335/tcp

CMD ["unbound", "-d", "-c", "/etc/unbound/unbound.conf"]
