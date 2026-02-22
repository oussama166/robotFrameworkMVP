*** Settings ***
Library             XML
Library             OperatingSystem  
Library         ../../libraries/xmlPretty.py
*** Variables ***
${CLI_TOKEN}       NOT_SET
${CLI_SESSION}     NOT_SET
${CLI_USERNAME}    NOT_SET


*** Keywords ***
# Add Missing Authentication Elements To Header
#     [Documentation]    Parses an XML file, checks the <Header> for specific authentication 
#     ...                tags, and adds them dynamically if they are missing. Saves to the original path.
#     [Arguments]    ${doc_path}    ${token_val}=12345    ${session_val}=xyz-987    ${username_val}=admin_user
    
#     # 1. Validation: Ensure the file actually exists before trying to parse it
#     File Should Exist    ${doc_path}
    
#     ${xml}=    Parse Xml    source=${doc_path}
    
#     # 2. Map the tags and their expected values into a dictionary
#     &{header_elements}=    Create Dictionary
#     ...    Token=${token_val}
#     ...    Session=${session_val}
#     ...    Username=${username_val}
    
#     # 3. Iterate through the dictionary to check and add elements dynamically
#     FOR    ${tag_name}    ${tag_value}    IN    &{header_elements}
#         ${count}=    Get Element Count    ${xml}    xpath=Header/${tag_name}
        
#         IF    ${count} == 0
#             # Dynamically construct the XML string (e.g., <Token>12345</Token>)
#             ${new_element}=    Parse Xml    <${tag_name}>${tag_value}</${tag_name}>
#             Add Element    ${xml}    ${new_element}    xpath=Header
#         END
#     END
    

#     # 4. Save the document and log the final state
#     Save Xml    ${xml}    ${doc_path}
#     ${result}=  Element To String    ${xml}
#     Pretty Print Xml    ${doc_path}

*** Settings ***
Library             XML
Library             OperatingSystem  

*** Keywords ***
Add Missing Authentication Elements To Header
    [Documentation]    Adds missing web-prefixed auth tags to the Header and ensures 
    ...                the xmlns:web namespace exists on the root Envelope.
    [Arguments]    ${doc_path}    ${prefix}=web:    ${ns_url}=http://www.example.com/webservice
    
    File Should Exist    ${doc_path}
    ${xml}=    Parse Xml    source=${doc_path}
    
    # 1. Add the namespace attribute to the root element (Envelope)
    # If no xpath is provided, Robot Framework targets the root element by default.
    Set Element Attribute    ${xml}    name=xmlns:web    value=${ns_url}
    
    # 2. Map the tags and their expected values into a dictionary
    &{header_elements}=    Create Dictionary
    ...    Token=${CLI_TOKEN}
    ...    Session=${CLI_SESSION}
    ...    Username=${CLI_USERNAME}
    
    # 3. Iterate and add missing elements with the prefix
    FOR    ${tag_name}    ${tag_value}    IN    &{header_elements}
        
        ${count}=    Get Element Count    ${xml}    xpath=Header/${tag_name}
        
        IF    ${count} == 0
            # Create the element (e.g., <web:Token>)
            ${new_element}=    Evaluate    xml.etree.ElementTree.Element("${prefix}${tag_name}")
            
            # Insert the text (e.g., "12345")
            Evaluate    setattr($new_element, 'text', '${tag_value}')
            
            # Add to the Header
            Add Element    ${xml}    ${new_element}    xpath=Header
        END
        
    END
    
    # 5. Save the document and log the final state
    Save Xml    ${xml}    ${doc_path}
    Pretty Print Xml    ${doc_path}
    ${result}=  Element To String    ${xml}
    Log    Updated XML Data:\n${result}