FROM openjdk:11-jdk-slim AS build
WORKDIR /app
COPY ./.mvn ./.mvn/
COPY pom.xml mvnw ./
RUN ./mvnw dependency:go-offline
COPY ./src ./src/
RUN ./mvnw package -DskipTests

FROM openjdk:11-jre-slim
COPY wait-for-it.sh .
COPY --from=build /app/target/*.jar /app.jar
RUN chmod +x wait-for-it.sh
ENTRYPOINT ["sh", "-c", "./wait-for-it.sh $HOTEL_SERVICE_HOST:$HOTEL_SERVICE_PORT -t 30 -s -- \
            ./wait-for-it.sh $SESSION_SERVICE_HOST:$SESSION_SERVICE_PORT -t 30 -s -- \"$@\"", "--"]
CMD ["java", "-jar", "/app.jar"]