# Robot Framework MVP

A well-structured Robot Framework test automation project using the **Page Object Model** pattern with **Browser** (Playwright) and **Requests** libraries.

## Project Structure

```
roboFrameWorkMVP/
├── tests/                    # Test suites
│   ├── e2e/                  # End-to-end / UI tests
│   │   └── login.robot
│   └── api/                  # API tests
│       └── users_api.robot
├── resources/                # Reusable resources
│   ├── keywords/             # Shared keyword files
│   │   ├── common.resource
│   │   └── api_keywords.resource
│   ├── page_objects/         # Page Object Model resources
│   │   ├── login_page.resource
│   │   └── dashboard_page.resource
│   └── variables/            # Environment & shared variables
│       ├── common_variables.resource
│       ├── env_dev.yaml
│       └── env_staging.yaml
├── libraries/                # Custom Python keyword libraries
│   └── custom_library.py
├── data/                     # Test data
│   └── test_data.yaml
├── config/                   # Configuration resources
│   └── browser_config.resource
├── results/                  # Test output (gitignored)
├── requirements.txt
└── robot.yaml                # Robot Framework run config
```

## Setup

```bash
# 1. Create and activate virtual environment
python -m venv .venv
source .venv/bin/activate

# 2. Install dependencies
pip install -r requirements.txt

# 3. Initialize Browser library (downloads Playwright browsers)
rfbrowser init
```

## Running Tests

```bash
# Run all tests
robot --outputdir results tests/

# Run only E2E tests
robot --outputdir results tests/e2e/

# Run only API tests
robot --outputdir results tests/api/

# Run with a specific environment
robot --outputdir results --variablefile resources/variables/env_dev.yaml tests/

# Run with tags
robot --outputdir results --include smoke tests/

# Run in parallel (with pabot)
pabot --outputdir results tests/

# Run with variables
robot -v CLI_TOKEN:${TOKEN} -v CLI_SESSION:${SESSION} -v CLI_USERNAME:${USERNAME} ${TEST_CASE_PATH} --outputdir results tests/api

# Dry run (validate syntax without executing)
robot --dryrun --outputdir results tests/
```

## Key Patterns

- **Page Object Model**: Each page has its own `.resource` file under `resources/page_objects/` with locators and page-specific keywords.
- **Layered Keywords**: Low-level page keywords → mid-level workflow keywords → high-level test keywords.
- **Environment Configs**: Use `--variablefile` to switch between dev/staging/prod variables.
- **Data-Driven**: External YAML files for test data, keeping tests clean.