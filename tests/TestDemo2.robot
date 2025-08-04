*** Settings ***
Documentation    To verify login functionality of the application
Library    SeleniumLibrary
Library    Collections
#Test Teardown    Close Browser
Resource    Resource.robot



*** Variables ***
${USERNAME}    rahulshettyacademy
${PASSWORD}    learning
${ERROR_MESSAGE}    Incorrect username/password.

*** Test Cases ***
Validate Login Functionality
    Open the browser and navigate to the application
    Fill the login form
    Verify login is successfull
    Verify the list of items
    Select The Card    iphone X

Verify the login form
    Open Application    ${BASE_URL}    ${DEFAULT_BROWSER}
    Fill the login details and form


*** Keywords ***
Open the browser and navigate to the application
    Open Application

Fill the login form
    Fill Login Form    ${USERNAME}    ${PASSWORD}

Verify login is successfull
    Verify Element Is Present On The Page     css=a[class='nav-link']

Verify the list of items
    @{expected_items}=    Create List    iphone X    Samsung Note 8    Nokia Edge    Blackberry
    @{items}=    Get WebElements    css=.card-title
    @{actual_items}=    Create List
    # Loop through the items and append their text to the actual_items list
    FOR    ${item}    IN    @{items}
        Log    ${item.text}     
        Append To List    ${actual_items}    ${item.text}

    END
    #compare the expected and actual items
    Lists Should Be Equal    ${expected_items}    ${actual_items}

Select the card
    ${index}    Set Variable    1
    [Arguments]    ${card_name}
    ${elements}=    Get WebElements    css=.card-title
    
    FOR    ${item}  IN    @{elements}
         Exit For Loop If    '${card_name}' == '${item.text}'
        ${index}= ${index} + 1

    END
    Click Button    css=.card:nth-child(${index}) .btn.btn-info


Fill the login details and form

    Input Text    id=username    rahulshettyacademy
    Input Text    id=password    learning
    Click Element    css:input[value='user']
    Wait Until Element Is Visible    css=button[id='okayBtn']
    Click Button    css:button[id='okayBtn']
    Click Button    css:button[id='okayBtn']
    Select From List By Value    css=select[class='form-control']    teach
    Select CheckBox    terms
    Checkbox Should Be Selected    id=terms
    Click Button    id=signInBtn




        
    

    