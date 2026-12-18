# syntax=docker/dockerfile:1
FROM eclipse-temurin:21-jre-alpine AS jre

FROM docker.io/michaelwadman/pi-agent:latest

COPY --from=jre /opt/java/openjdk /opt/java/openjdk

ENV JAVA_HOME=/opt/java/openjdk
ENV PATH="${JAVA_HOME}/bin:${PATH}"

RUN java -version
