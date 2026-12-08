
# 🧪 E2E Web API Robot – Login Tests Automation

A sample project demonstrating automated login and authentication testing using **Robot Framework**, with both backend and frontend testing approaches.

The project focuses on End-to-End (E2E) test automation, covering API requests and browser interactions to validate authentication workflows.

---

## 🚀 Technologies and Tools

| Component | Technology |
|---|---|
| Programming Language | Python |
| Test Automation Framework | Robot Framework |
| Backend Testing | RequestsLibrary |
| Frontend Testing | SeleniumLibrary |
| Browser Automation | Chrome, Firefox and Edge |
| Test Reports | Robot Framework HTML and XML reports |

---

## 📂 Project Structure

Below is the organization of the project's main directories and files:

```text
├── libraries/                           # Custom Python libraries for HTML parsing and validation
│   └── backend/
│       └── html_parser.py               # HTML parser for backend tests
├── reports/                             # Test execution reports
├── resources/                           # Shared backend and frontend keywords
│   ├── backend/
│   │   └── auth_keywords.resource       # Reusable keywords for API authentication and session management
│   └── frontend/
│       ├── base_page.resource           # Base resource for shared browser operations and navigation
│       ├── login_page.resource          # Page Object for the application login page
│       └── secure_page.resource         # Page Object for the authenticated secure area
├── tests/                               # Robot Framework test suites
│   ├── test_login_backend.robot         # Backend login test suite
│   └── test_login_frontend.robot        # Frontend login test suite
├── variables/                           # Configuration and message variables
│   ├── config.py                        # Configuration variables
│   └── messages.py                      # Message variables
├── .gitignore                           # Git ignore file
├── README.md                            # Project documentation
└── requirements.txt                     # Python package dependencies
```

---

## ⚙️ Installation and Setup

### Prerequisites

- Python installed.
- Google Chrome, Mozilla Firefox or Microsoft Edge installed (for frontend tests).
- The application under test must be accessible through the configured `APP_BASE_URL`.


### Clone the repository

```bash
git clone https://github.com/glberton/e2e_web_api_robot.git
```

### Create and activate a virtual environment

For Windows using Git Bash:

```bash
python -m venv .venv
source .venv/Scripts/activate
```

For Linux/macOS:

```bash
python3 -m venv .venv
source .venv/bin/activate
```

### Install dependencies

Clone the repository and install the required Python packages:

```bash
pip install -r requirements.txt
```

---

## 💻 Test Execution

### Execution via Command Line (CLI)

By default, all test suites (Backend and Frontend) are executed using Chrome in headless mode (Browser not visible).

```bash
robot ./tests
```

### Run a specific test suite

You can also specify which test file to execute:

```bash
robot ./tests/test_login_backend.robot
```

### Run tests by tags

Use `-i <Tag>` to execute tests with a specific tag:

- `Backend`: Backend authentication tests.
- `Frontend`: Frontend authentication tests.
- `Authentication`: Authentication-related tests.

Examples:

```bash
robot -i Backend ./tests
robot -i Frontend ./tests
robot -i Authentication ./tests
```

### Configure execution variables

Use `-v <variable_name>:<value>` to override configuration variables.

For example, to select a browser and define test credentials:

```bash
robot -v BROWSER:Firefox -v TEST_USERNAME:practice ./tests
```

To enable or disable headless mode:

```bash
robot -v BROWSER:Firefox -v HEADLESS:true ./tests
robot -v BROWSER:Firefox -v HEADLESS:false ./tests
```

Supported browsers:

- Chrome
- Firefox
- Edge

### Customize report output directory

Use `-d <path>` to specify where execution reports will be saved:

```bash
robot -d ./reports ./tests
```

A customized folder based on the current date and time can also be used (Linux):

```bash
robot -d "./reports/$(date +%Y%m%d_%H%M%S)" ./tests
```

### Combine execution options

Options can be combined to customize test execution:

```bash
robot -v BROWSER:Chrome \
      -v HEADLESS:true \
      -v TEST_USERNAME:practice \
      -d "./reports/$(date +%Y%m%d_%H%M%S)" \
      ./tests
```

---

## 🌎 Environment Variables

The project also supports environment variables for configuration.

| Variable | Description |
|---|---|
| `APP_BASE_URL` | Base URL of the application under test |
| `TEST_USERNAME` | Username used for authentication tests |
| `TEST_PASSWORD` | Password used for authentication tests |
| `BROWSER` | Browser used for frontend tests (Chrome, Firefox or Edge) |
| `HEADLESS` | Turns the browser visible/hidden during the execution  (`false` / `true`) |
| `IMPLICIT_WAIT` | Selenium implicit wait timeout (seconds) |
| `EXPLICIT_WAIT` | Selenium explicit wait timeout (seconds) |

Example (Linux):

```bash
export BROWSER=Firefox
export HEADLESS=false
export APP_BASE_URL=http://localhost:3000

robot ./tests
```

Environment variables can also be defined inline:

```bash
BROWSER=Firefox HEADLESS=true robot ./tests
```

**Configuration precedence:**

When the same variable is defined in multiple places, the command-line value takes priority over the environment variable, which takes priority over the project's default configuration.

For sensitive information, such as passwords, prefer environment variables rather than hardcoding credentials in test files or committing them to the repository.

---

## 📊 Test Reports

Robot Framework generates the following reports for each test execution:

| File | Description |
|---|---|
| `output.xml` | Structured execution results in XML format |
| `log.html` | Detailed execution log, including keywords and messages |
| `report.html` | Summary of test execution results |

By default, reports are saved in the current working directory.

Use the `-d` option to specify a different output directory.

Open `report.html` to view the execution summary and `log.html` to investigate individual test steps and failures.

---

## 🧪 Test Scenarios

The project currently implements ten automated test functions covering authentication workflows through backend and frontend testing.

### Backend Authentication Tests

| Test Scenario | Description |
|---|---|
| Valid Login | Verifies successful authentication and session cookie creation. |
| Authenticated Access | Verifies authenticated access to the protected endpoint. |
| Logout | Verifies that the session is invalidated after logout. |
| Invalid Username | Verifies that authentication fails with an invalid username. |
| Invalid Password | Verifies that authentication fails with an invalid password. |


### Frontend Authentication Tests

| Test Scenario | Description |
|---|---|
| Valid Login | Verifies successful authentication and access to the secure area. |
| Authenticated Access | Verifies authenticated access to the protected page. |
| Logout | Verifies that the authentication session is invalidated after logout. |
| Invalid Username | Verifies that authentication fails with an invalid username. |
| Invalid Password | Verifies that authentication fails with an invalid password. |
