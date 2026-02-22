*** Settings ***
Documentation       Keywords for REST API testing.
Library             RequestsLibrary
Library             Collections
Resource            ../variables/common_variables.resource

*** Keywords ***
Create API Session
    [Documentation]    Creates a requests session for the API.
    [Arguments]    ${alias}=api    ${headers}=${DEFAULT_HEADERS}
    Create Session    ${alias}    ${API_BASE_URL}    headers=${headers}    verify=${True}

Create Authenticated API Session
    [Documentation]    Creates a requests session with an auth token.
    [Arguments]    ${token}    ${alias}=api_auth
    ${headers}=    Create Dictionary    Authorization=Bearer ${token}    Content-Type=application/json
    Create Session    ${alias}    ${API_BASE_URL}    headers=${headers}    verify=${True}

Verify Response Status
    [Documentation]    Validates the HTTP status code of a response.
    [Arguments]    ${response}    ${expected_status}=200
    Should Be Equal As Integers    ${response.status_code}    ${expected_status}

Verify Response Contains Key
    [Documentation]    Validates that the JSON response contains a specific key.
    [Arguments]    ${response}    ${key}
    Dictionary Should Contain Key    ${response.json()}    ${key}

Get Response JSON Value
    [Documentation]    Extracts a value from a JSON response by key.
    [Arguments]    ${response}    ${key}
    ${json}=    Set Variable    ${response.json()}
    ${value}=    Get From Dictionary    ${json}    ${key}
    RETURN    ${value}
