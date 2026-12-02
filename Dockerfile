
# STAGE 1 - Build
FROM eclipse-temurin:17-jdk AS build

WORKDIR /app

COPY HelloApplication.java .
docker build -t devops-lab:2.0 .
RUN javac HelloApplication.java

# STAGE 2 - Runtime
FROM eclipse-temurin:17-jre

WORKDIR /app

COPY --from=build /app/HelloApplication.class .

ENTRYPOINT ["java", "-Xmx128m", "HelloApplication"]