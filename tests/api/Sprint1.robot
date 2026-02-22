*** Settings ***
Resource            ../../resources/keywords/common.resource
Resource           ../../resources/variables/common_variables.resource
Library             Collections
Library             XML


*** Test Cases ***
Add New Header to request
    [Documentation]    This test case adds a new header to the request and verifies it.
    [Tags]    Sprint1
    Add Missing Authentication Elements To Header    doc_path=${IMPORT_CMD}
