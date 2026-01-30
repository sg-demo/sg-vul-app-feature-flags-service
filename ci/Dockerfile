# syntax=docker/dockerfile:1
# Service: feature-flags-service
# Owner: team-platform
# Image: registry.sg-vul-app.example/feature-flags-service
ARG APP_VERSION=1.0.8
FROM openjdk:17.0.2-jdk-slim
LABEL org.opencontainers.image.title="feature-flags-service-ci"
ENV CI=true MAVEN_OPTS=-Xmx1g
WORKDIR /build
COPY . /build
RUN mkdir -p /build/reports
USER 10001
VOLUME /build/reports
ENTRYPOINT ["sh","-c","./mvnw -B verify"]
