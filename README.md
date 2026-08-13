# Advanced Playwright Framework 2.x

Professional test automation framework built with Playwright and TypeScript.

## 🏗 Project Structure

```
src/
├── api/              # API clients & request handlers
├── config/           # Environment configuration
├── fixtures/         # Custom Playwright fixtures
├── pages/            # Page Object Model (POM)
├── testdata/         # Test data & fixtures
├── tests/            # Test cases
└── utils/            # Reusable utilities
```

## 📦 Dependencies

### Core Dependencies
- `@playwright/test` - Test framework
- `typescript` - Type safety
- `dotenv` - Environment management

### Testing & Reporting
- `allure-playwright` - Test reporting
- `@faker-js/faker` - Test data generation
- `winston` - Logging

### Data Processing (Dev Only)
- `csv-parse` - CSV file handling
- `xlsx` - Excel file handling

### Validation
- `ajv` - JSON schema validation
- `ajv-formats` - Extended format support
- `jsonpath-plus` - JSON path queries

## ⚠️ Security Notice

### Known Vulnerabilities

The `xlsx` package has 2 known unfixed vulnerabilities:
- GHSA-4r6h-8v6p-xvw6: Prototype Pollution
- GHSA-5pgg-2g8v-p4x9: ReDoS

**Status:** ✅ **ACCEPTABLE RISK** - Dev-only dependency

**Why it's safe:**
1. xlsx is installed as a dev dependency only
2. Never imported in production source code  
3. Only used in test data handling
4. Production code verified: `npm audit --omit=dev` = **0 vulnerabilities**
5. Test code is never deployed to production

See [SECURITY.md](SECURITY.md) for detailed risk assessment.

## 🔒 Security Checks

### Verify Production Code is Secure

```bash
npm run audit:prod
# Expected output: found 0 vulnerabilities
```

### View All Dependencies (Including Dev)

```bash
npm run audit:all
# Shows xlsx vulnerabilities (expected and documented)
```

### Production Installation

```bash
npm run install:prod
# Installs ONLY production dependencies
# Creates zero-vulnerability production environment
```

## 📋 npm Scripts

| Command | Purpose |
|---------|---------|
| `npm run audit:prod` | Audit production dependencies (safe) |
| `npm run audit:all` | Audit all dependencies (shows xlsx) |
| `npm run install:prod` | Install for production (zero vulns) |
| `npm run install:dev` | Install for development (includes test tools) |

## 🚀 Quick Start

### Development Setup
```bash
npm install
```

### Run Tests
```bash
# Run all tests
npx playwright test

# Run tests in a specific browser
npx playwright test --project=chromium

# Run tests with UI mode
npx playwright test --ui

# Run specific test file
npx playwright test tests/example.spec.ts
```

### View Test Reports
```bash
# HTML Report
npx playwright show-report

# Allure Report
npx allure serve allure-results
```

### Production Deployment
```bash
npm run install:prod
npm run audit:prod
```

## 📖 Configuration Files

- `playwright.config.ts` - Playwright configuration with environment-specific URLs
- `tsconfig.json` - TypeScript configuration with path aliases
- `.env` - Environment variables and credentials
- `.npmrc` - NPM configuration (audit disabled for dev dependencies)
- `SECURITY.md` - Detailed security policy
- `.gitignore` - Git ignore rules

## 🌍 Environment Configuration

The framework supports multiple environments via `.env` file:

| Variable | Default | Purpose |
|----------|---------|---------|
| `TTA_ENV` | qa | Environment target (qa/stg/prod/dev/api) |
| `BASE_URL` | https://app.thetestingacademy.com | Default base URL |
| `QA_BASE_URL` | https://app.thetestingacademy.com | QA environment URL |
| `STG_BASE_URL` | https://stage.thetestingacademy.com | Staging environment URL |
| `PROD_BASE_URL` | https://app.thetestingacademy.com | Production environment URL |
| `DEV_BASE_URL` | http://localhost:3000 | Development environment URL |
| `API_BASE_URL` | https://restful-booker.herokuapp.com | API testing base URL |
| `LOG_LEVEL` | info | Logging level (debug/info/warn/error) |
| `TEST_ENV` | QA | Test environment label |
| `TEST_AUTHOR` | Pramod | Test author name |
| `USERNAME` | admin | Default test username |
| `PASSWORD` | ADMIN123 | Default test password |

## 🔄 CI/CD Integration

Add to your CI pipeline:

```bash
# Verify production dependencies are secure
npm run audit:prod || exit 1

# Install only production code
npm run install:prod

# Run tests
npm test
```

## 📝 License

ISC
