FROM openjdk:11-jdk-slim AS build
WORKDIR /app
COPY ./.mvn ./.mvn/
COPY pom.xml mvnw ./
# Сборка зависимостей
RUN ./mvnw dependency:go-offline
COPY ./src ./src/
# Сборка проекта
RUN ./mvnw package -DskipTests

FROM openjdk:11-jre-slim
COPY wait-for-it.sh .
COPY --from=build /app/target/*.jar /app.jar
RUN chmod +x wait-for-it.sh
ENTRYPOINT ["sh", "-c", "./wait-for-it.sh $POSTGRES_HOST:$POSTGRES_PORT -t 30 -s -- \
            ./wait-for-it.sh $RABBIT_MQ_HOST:$RABBIT_MQ_PORT -t 30 -s -- \
            ./wait-for-it.sh $HOTEL_SERVICE_HOST:$HOTEL_SERVICE_PORT -t 30 -s -- \
            ./wait-for-it.sh $LOYALTY_SERVICE_HOST:$LOYALTY_SERVICE_PORT -t 30 -s -- \
            ./wait-for-it.sh $PAYMENT_SERVICE_HOST:$PAYMENT_SERVICE_PORT -t 30 -s -- \"$@\"", "--"]
CMD ["java", "-jar", "/app.jar"]