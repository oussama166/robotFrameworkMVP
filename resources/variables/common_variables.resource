*** Settings ***
Documentation       Common variables used across all test suites.

*** Variables ***
# URLs - override per environment via variable files
${BASE_URL}             https://example.com
${API_BASE_URL}         https://api.example.com

# Default credentials (override in env-specific files or CI secrets)
${DEFAULT_USERNAME}     testuser
${DEFAULT_PASSWORD}     testpass123

# API headers
&{DEFAULT_HEADERS}      Content-Type=application/json    Accept=application/json

# Timeouts
${SHORT_TIMEOUT}        5s
${DEFAULT_TIMEOUT}      15s
${LONG_TIMEOUT}         30s

# Paths
${DATA_DIR}             ${CURDIR}/../../data
${IMPORT_CMD}           ${DATA_DIR}/SIEE-33411.xml

# Environnement ciblé : 'ap2' ou 'dev3' (par défaut 'ap2')
${TARGET_ENV}           ap2

