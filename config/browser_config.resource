*** Settings ***
Documentation       Browser and viewport configuration.

*** Variables ***
${BROWSER}              chromium
${HEADLESS}             True
&{VIEWPORT}             width=1920    height=1080
${DEFAULT_TIMEOUT}      15s
${DOWNLOAD_DIR}         ${CURDIR}/../results/downloads
