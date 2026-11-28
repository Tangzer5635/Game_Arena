# ---- Build du backend Spring Boot ----
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /build

# Les dependances d abord : ce calque reste en cache tant que pom.xml ne change pas.
COPY pom.xml .
RUN mvn -B -q dependency:go-offline

COPY src ./src
RUN mvn -B -q package -DskipTests

# ---- Image d execution ----
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app

RUN addgroup -S arena && adduser -S arena -G arena
COPY --from=build /build/target/*.jar app.jar

USER arena
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
