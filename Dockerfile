# syntax=docker/dockerfile:1
FROM docker.io/michaelwadman/pi-agent:latest

# Upstream image runs as root; do not add USER here.
# Install Java 21 (JRE). Для javac замените на openjdk21-jdk-headless.
RUN set -eux; \
    if command -v apk >/dev/null 2>&1; then \
        apk add --no-cache openjdk21-jre-headless; \
    elif command -v apt-get >/dev/null 2>&1; then \
        apt-get update; \
        DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends default-jre-headless; \
        rm -rf /var/lib/apt/lists/*; \
    else \
        echo "Unsupported base image: neither apk nor apt-get found" >&2; \
        exit 1; \
    fi; \
    java -version
