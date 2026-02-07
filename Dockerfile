# ── Base image with JRE 17 (matches Spring-Boot 3.x default) ────────────────
FROM eclipse-temurin:21-jre

# ── App lives in /app inside the container ──────────────────────────────────
WORKDIR /app

# Copy the fat JAR that STS produced
COPY target/*.jar app.jar

# Copy your application.properties so Spring can pick it up
# Expose the port defined in application.properties
EXPOSE 9090

# Boot the app and tell Spring where the externalised properties live
ENTRYPOINT ["java","-jar","app.jar"]