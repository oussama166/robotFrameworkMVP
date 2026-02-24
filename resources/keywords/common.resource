*** Settings ***
Library             XML
Library             OperatingSystem  
Library             Collections
Library             ../../libraries/xmlPretty.py

*** Variables ***
${CLI_TOKEN}       12345
${CLI_SESSION}     xyz-987
${CLI_USERNAME}    admin_user

*** Keywords ***
Add Missing Authentication Elements To Header
    [Documentation]    Version compatible Robot Framework 3.x
    [Arguments]    ${doc_path}    ${prefix}=web:    ${ns_url}=http://www.example.com/webservice
    
    File Should Exist    ${doc_path}
    ${xml}=    Parse Xml    ${doc_path}
    
    # 1. Ajouter le namespace au root (Envelope)
    Set Element Attribute    ${xml}    xmlns:web    ${ns_url}
    
    # 2. Créer le dictionnaire
    ${header_elements}=    Create Dictionary
    ...    Token=${CLI_TOKEN}
    ...    Session=${CLI_SESSION}
    ...    Username=${CLI_USERNAME}
    
    # 3. Boucle FOR (Syntaxe RF 3.x)
    ${keys}=    Get Dictionary Keys    ${header_elements}
    FOR    ${tag_name}    IN    @{keys}
        ${tag_value}=    Get From Dictionary    ${header_elements}    ${tag_name}
        ${count}=    Get Element Count    ${xml}    xpath=Header/${tag_name}
        
        # Utilisation de Run Keyword If pour simuler le bloc IF
        Run Keyword If    ${count} == 0    Add Web Element To Header    ${xml}    ${prefix}    ${tag_name}    ${tag_value}
    END
    
    # 4. Save et Log
    Save Xml    ${xml}    ${doc_path}
    ${result}=  Element To String    ${xml}
    Log    Updated XML Data:\n${result}
    Pretty Print Xml    ${doc_path}  # Assure-toi que ton script python est bien importé

Add Web Element To Header
    [Arguments]    ${xml}    ${prefix}    ${tag_name}    ${tag_value}
    # 1. Création de l'élément via ElementTree
    ${new_element}=    Evaluate    xml.etree.ElementTree.Element("${prefix}${tag_name}")    modules=xml.etree.ElementTree
    
    # 2. Assignation du texte (La méthode propre en Python)
    Evaluate    setattr($new_element, 'text', """${tag_value}""")
    
    # 3. Ajout au parent
    Add Element    ${xml}    ${new_element}    xpath=Header