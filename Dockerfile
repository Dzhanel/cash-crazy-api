# ---- Build stage ----
FROM eclipse-temurin:21-jdk AS build

WORKDIR /app

# Copy Gradle wrapper and build files
COPY gradlew .
COPY gradle gradle
COPY build.gradle settings.gradle ./
RUN chmod +x gradlew

# Force Gradle to use the installed JDK
ENV JAVA_HOME=/opt/java/openjdk

# Download dependencies
RUN ./gradlew dependencies --no-daemon || return 0

# Copy the source code
COPY src src

# Build the JAR
RUN ./gradlew bootJar --no-daemon

# ---- Run stage ----
FROM eclipse-temurin:21-jdk
WORKDIR /app

COPY --from=build /app/build/libs/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "app.jar"]