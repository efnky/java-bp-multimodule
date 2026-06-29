FROM maven:3.9-eclipse-temurin-21 AS builder
WORKDIR /build
COPY pom.xml ./
COPY web-a ./web-a
COPY web-b ./web-b
RUN mvn -B -q clean package -DskipTests

FROM eclipse-temurin:21-jre-jammy
WORKDIR /app
RUN groupadd -r appuser && useradd -r -g appuser -u 1001 appuser
COPY --from=builder /build/web-a/target/*.jar ./web-a.jar
COPY --from=builder /build/web-b/target/*.jar ./web-b.jar
EXPOSE 8080
USER appuser
CMD ["java", "-jar", "web-a.jar"]