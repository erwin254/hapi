# Imagen Linux del servidor HAPI FHIR (Spring Boot 3 + Java 21).
# Para Windows/WAMP sigue sirviendo Dockerfile.local.
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /src
COPY pom.xml .
RUN mvn -B -q dependency:go-offline
COPY src ./src
RUN mvn -B -q -DskipTests package

FROM eclipse-temurin:21-jre
WORKDIR /app
RUN useradd -r -u 10001 hapi
COPY --from=build /src/target/*.jar /app/app.jar
USER hapi
EXPOSE 8080
ENTRYPOINT ["java","-XX:MaxRAMPercentage=75","-jar","/app/app.jar"]
