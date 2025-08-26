FROM maven:3.9.11-amazoncorretto-21 as base

ENV DIR /app
WORKDIR $DIR
ARG PORT

FROM base as dev

COPY pom.xml .
RUN mvn -q -e -DskipTest dependency:go-offline

EXPOSE ${PORT}
EXPOSE 5005

CMD ["mvn","spring-boot:run","-Dspring-boot.run.profiles=dev","-Dspring-boot.run.jvmArguments=-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005 -Dspring.devtools.restart.poll-interval=2s -Dspring.devtools.restart.quiet-period=1s"]


