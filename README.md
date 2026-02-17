# home-test-api (Karate)

## Prerequisites

- Java 17+
- Maven 3.9+
- Docker

## Start the API (Docker)

```bash
docker pull automaticbytes/demo-app
docker run -p 3100:3100 automaticbytes/demo-app
```

API base URL: `http://localhost:3100/api`

## Run the tests

```bash
mvn test
```

### Custom base URL (optional)

```bash
mvn test -DbaseUrl=http://localhost:3100/api
```

> **Note:** If you re-run the tests without restarting the Docker container, some scenarios may fail because item id `10` already exists. Restart the container for a clean state.

## Reports

- Karate HTML report is generated under `target/karate-reports/`.
