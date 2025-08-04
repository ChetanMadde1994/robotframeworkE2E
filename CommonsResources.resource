*** Settings ***
Documentation    This resource file contains common keywords and variables.

*** Variables ***
${BASE_URL}    https://rahulshettyacademy.com/loginpagePractise/
${DEFAULT_BROWSER}    Chrome
${TIMEOUT}    10s

*** Keywords ***
Open Application
    [Arguments]    ${url}=${BASE_URL}    ${browser}=${DEFAULT_BROWSER}
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${TIMEOUT}

Close Application
    Close Browser

Fill Login Form
    [Arguments]    ${username}    ${password}
    Input Text    id=username    ${username}
    Input Text    id=password    ${password}
    Click Button    id=signInBtn

Verify Error Message
    [Arguments]    ${expected_message}
    ${error_message}=    Get Text    css=.alert-danger
    Should Be Equal As Strings    ${error_message}    ${expected_message}