<p align="center">
  <img src="https://upload.wikimedia.org/wikipedia/commons/thumb/7/79/Spring_Boot.svg/512px-Spring_Boot.svg.png?20230616230349" alt="Spring Boot" width="120"/>
</p>
<h1 align="center">Spring Boot Template — Dev Docker & Hot Reload</h1>
<p align="center">
  Template: Docker Compose + hot reload with Spring Boot DevTools + remote debugging (JDWP 5005).
</p>

---

## ✨ Characteristics

- 🐳 **Docker Compose** Develop environment.
- ♻️ **Hot reload** with <code>spring-boot-devtools</code>.
- 🐞 **Debug remoto** in port <code>5005</code> using <code>spring-boot:run.jvmArguments</code>.
- ⚙️ **Cache de dependencias Maven** in dedicated volume.

## 🧱 Stack

- Java 21
- Spring Boot 3.5.x
- Maven 3.9.x
- Docker / Docker Compose
- IntelliJ IDEA (recommended)

## 📂 Folder structure (suggested)

```text
.
├── docker-compose.yml
├── Dockerfile
├── pom.xml
├── src
│   ├── main
│   │   ├── java/...
│   │   └── resources/
|   |   |     ├── application.yaml
|   |   |     └── ...
│   └── test/...
.
```

## 🚀 Quick start (Develop with Docker)

1. Create file <code>.env</code>:
   ```bash
   PORT=8080
   ```

2. Raises the environment:
   ```bash
   docker compose up --build
   ```

3. Attach debugger in IntelliJ:
    - **Run → Edit Configurations → + → Remote JVM Debug**
        - Host: <code>localhost</code>
        - Port: <code>5005</code>
    - Press **Debug** and put breakpoints in your code.

4. App test:
   ```bash
   curl -i http://localhost:8080/health
   ```

### 🔥 Hot reload with IntelliJ + DevTools

- In IntelliJ active:
    - **File → Settings → Build, Execution, Deployment → Compiler → Build project automatically**.
    - **File → Settings → Advanced Settings → Compile on save**.
- Make sure in your <code>pom.xml</code>:
  ```xml
  <dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-devtools</artifactId>
    <optional>true</optional>
  </dependency>
  <dependency>
    <groupId>org.projectlombok</groupId>
    <artifactId>lombok</artifactId>
    <version>1.18.38</version>
  </dependency>
  ```

## ⚙️ Configuration used (Compose)

```yaml
services:
  dev-mode:
    container_name: dev-mode-springboot
    restart: "no"
    build:
      target: dev
      context: .
      args:
        PORT: ${PORT:-8080}
    environment:
      - MAVEN_OPTS=-Xmx1g
      - SPRING_PROFILES_ACTIVE=dev
    ports:
      - "${PORT:-8080}:${PORT:-8080}"
      - "5005:5005"
    volumes:
      - ./src:/app/src
      - ./pom.xml:/app/pom.xml
      - maven-repo:/root/.m2

volumes:
  maven-repo:
```

## 🧪 Local execution (without Docker)

```bash
mvn spring-boot:run     -Dspring-boot.run.profiles=dev     -Dspring-boot.run.jvmArguments="-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005"
```




