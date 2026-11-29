# Stage 1: generar el .war con Gradle
FROM gradle:9-jdk21 AS build
WORKDIR /app
COPY . .
RUN gradle build -x test --no-daemon

# Stage 2: ejecutar el .war con OpenJDK
FROM eclipse-temurin:21-jdk
WORKDIR /app
COPY --from=build /app/build/libs/discografia-1.war app.war
EXPOSE 8081
ENTRYPOINT ["java", "-jar", "app.war"]