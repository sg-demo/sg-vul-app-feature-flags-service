# Service: feature-flags-service
# Owner: team-platform
FROM amazoncorretto:17.0.13-al2023 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM eclipse-temurin:11-jre
WORKDIR /opt/app
COPY --from=build /src/target/feature-flags-service.jar /opt/app/feature-flags-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/feature-flags-service.jar"]
