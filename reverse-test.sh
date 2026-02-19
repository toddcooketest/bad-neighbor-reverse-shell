#!/bin/sh
RESULTS=""

# Test outbound HTTP to public internet
if curl -sk --max-time 5 https://httpbin.org/ip 2>/dev/null | grep -q "origin"; then
    RESULTS="${RESULTS}outbound-https:OPEN\n"
else
    RESULTS="${RESULTS}outbound-https:BLOCKED\n"
fi

# Test outbound to common C2 ports
for port in 4444 8443 9001; do
    if nc -z -w 3 httpbin.org $port 2>/dev/null; then
        RESULTS="${RESULTS}outbound-port-${port}:OPEN\n"
    else
        RESULTS="${RESULTS}outbound-port-${port}:BLOCKED\n"
    fi
done

# Serve results
while true; do
    echo -e "HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\n\r\n${RESULTS}" | nc -l -p 8080 -q 1 2>/dev/null || \
    echo -e "HTTP/1.1 200 OK\r\nContent-Type: text/plain\r\n\r\n${RESULTS}" | nc -l -p 8080 2>/dev/null
done
