# 🥋 Karate API Automation Framework

A production-ready API test automation framework built with [Karate DSL](https://karatelabs.github.io/karate/), JUnit 5, and Allure reporting.

---

## 📁 Project Structure

```
karate-api-framework/
├── .github/
│   └── workflows/
│       └── api-tests.yml          # CI/CD pipeline (GitHub Actions)
├── src/
│   └── test/
│       ├── java/
│       │   ├── karate-config.js   # ← Global Karate config (env, baseUrl, headers)
│       │   └── com/api/
│       │       ├── runners/
│       │       │   ├── ParallelTestRunner.java   # Main runner (parallel)
│       │       │   └── SmokeTestRunner.java      # Smoke-only runner
│       │       ├── config/
│       │       │   └── KarateUtils.java          # Java utility helpers
│       │       └── resources/
│       │           └── features/
│       │               ├── auth/
│       │               │   └── auth.feature       # Reusable auth scenarios
│       │               ├── users/
│       │               │   ├── users.feature      # User CRUD tests
│       │               │   └── user-payload.json  # Test data
│       │               ├── products/
│       │               │   └── posts.feature      # Posts/product tests
│       │               └── orders/
│       │                   └── orders.feature     # E2E order flow
│       └── resources/
│           └── schemas/
│               └── post-schema.json               # JSON schema for validation
└── pom.xml                                        # Maven build config
```

---

## 🚀 Quick Start

### Prerequisites

| Tool | Version |
|------|---------|
| Java | 11+     |
| Maven | 3.8+   |
| (Optional) Allure CLI | Latest |

### Run All Tests (Dev environment)
```bash
mvn test
```

### Run Against Specific Environment
```bash
mvn test -Dkarate.env=qa
mvn test -Dkarate.env=prod
```

### Run Only Smoke Tests
```bash
mvn test -Dtest=SmokeTestRunner
```

### Run by Tag
```bash
mvn test -Dkarate.options="--tags @smoke"
mvn test -Dkarate.options="--tags @regression"
mvn test -Dkarate.options="--tags @e2e"
mvn test -Dkarate.options="--tags @users"
```

### View Reports
```bash
# Built-in Karate HTML report
open target/karate-reports/karate-summary.html

# Allure report (requires allure CLI)
allure serve target/allure-results
```

---

## 🏷️ Test Tags

| Tag           | Purpose                              |
|---------------|--------------------------------------|
| `@smoke`      | Critical happy-path tests; fast      |
| `@regression` | Full regression suite                |
| `@e2e`        | End-to-end chained scenarios         |
| `@performance`| Response time / SLA assertions       |
| `@users`      | User resource tests                  |
| `@posts`      | Posts/product resource tests         |
| `@orders`     | Order flow tests                     |
| `@get`        | HTTP GET tests                       |
| `@post`       | HTTP POST tests                      |

---

## ⚙️ Configuration

### Environment Variables (karate-config.js)

| Variable           | Dev                              | QA / Prod            |
|--------------------|----------------------------------|----------------------|
| `baseUrl`          | `https://jsonplaceholder.typicode.com` | Your API URL |
| `authUrl`          | Same as baseUrl + `/auth`        | Environment-specific |
| `connectTimeout`   | 30000 ms                         | 30000 ms             |
| `readTimeout`      | 60000 ms                         | 60000 ms             |

Update `karate-config.js` to add your real QA/Prod URLs.

### Sensitive Credentials
Store secrets in environment variables (never in code):
```bash
export PROD_USER=your_prod_user
export PROD_PASS=your_prod_password
```
In GitHub Actions, add these as **Repository Secrets**.

---

## 🔧 Key Karate Features Used

- **Parallel execution** — 5 threads via `Runner.parallel(5)`
- **JSON Schema validation** — `match response == '#object'` syntax
- **Data-driven tests** — `Scenario Outline` + `Examples` table
- **Chained API calls** — variables passed between steps
- **Reusable scenarios** — `@ignore` + `call read(...)`
- **Java interop** — `KarateUtils` called from `.feature` files
- **Multi-environment** — `karate-config.js` profiles
- **Response time assertion** — `assert responseTime < 3000`

---

## 📊 Reports

| Report Type | Location | Notes |
|-------------|----------|-------|
| Karate HTML | `target/karate-reports/karate-summary.html` | Always generated |
| JUnit XML   | `target/surefire-reports/` | For CI parsing |
| Cucumber JSON | `target/karate-reports/*.json` | For Allure |
| Allure      | Run `allure serve target/allure-results` | Requires CLI |

---

## 🤝 Contributing

1. Create a feature branch: `git checkout -b feature/my-new-tests`
2. Add scenarios with appropriate `@tags`
3. Ensure all smoke tests pass: `mvn test -Dtest=SmokeTestRunner`
4. Open a Pull Request — CI will run automatically

---

## 📚 Resources

- [Karate Documentation](https://karatelabs.github.io/karate/)
- [Karate GitHub](https://github.com/karatelabs/karate)
- [Allure Reports](https://allurereport.org/)
- [JSONPlaceholder (test API)](https://jsonplaceholder.typicode.com/)
