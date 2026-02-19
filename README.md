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

## Reports

- Karate HTML report is generated under `target/karate-reports/`.

---

## Changes & Decisions

These changes were made as a way to improve the efficiency and stability of the tests, and to convert them into a test suite that can be reusable without needing to restart docker.

### 1. Dynamic shared ID via `callonce` instead of hardcoded `10` (Stability)

I originally used a hardcoded id to add items, to easily fulfill the test requirements, but at the cost of needing to restart the docker instance for each rerun, because the id already exists in the API.
No more hardcode. Now a unique id is generated, once per run using `callonce` with `java.lang.System.currentTimeMillis()`. This is shared across all scenarios.
I thought about using a random UUID, but using a timestamp seemed like the best solution here because its numeric and always unique.

### 2. Shared `testItem` variable in Background (Reusability)

To make it reusable, I define `{ id, name, image, price }` once as `testItem` and reuse it in scenarios 3, 4 and 6. Now if test data changes in the future, I only need to change it in one place.

### 3. `#string` instead of `#present` (Stability)

For stability, I replaced `#present` for `#string`. This should check that the field is present, but also of the expected type, for a stronger validation.

### 4. Use `${karate.version}` property in `pom.xml` (Efficiency)

I defined `karate.version` on the POM, but the dependency was actually hardcoded. Now we have the version defined in a single place.
