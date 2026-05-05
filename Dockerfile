# Multi-stage build for Java application
FROM eclipse-temurin:25-jdk AS builder

WORKDIR /app

# Copy build files
COPY . .

# Build the application (example with Maven)
RUN ./mvnw clean package -DskipTests

# Runtime stage
FROM eclipse-temurin:25-jre

WORKDIR /app

# Copy built application from builder
COPY --from=builder /app/target/*.jar app.jar

# Use a non-root runtime UID/GID without relying on useradd/adduser availability
RUN mkdir -p /home/appuser && chown -R 1000:1000 /app /home/appuser
USER 1000:1000

# Expose port
EXPOSE 8080

# Run application with optimized JVM settings
ENTRYPOINT ["java", "-XX:+UseG1GC", "-XX:MaxRAMPercentage=75.0", "-jar", "app.jar"]
