*** Settings ***
Documentation    This resource file contains common keywords and variables.
Library    SeleniumLibrary


*** Variables ***
${BASE_URL}    https://rahulshettyacademy.com/loginpagePractise/
${DEFAULT_BROWSER}    Firefox
${TIMEOUT}    10s
${ERROR_MESSAGE}    Incorrect username/password.
${USERNAME}    rahulshettyacademy
${PASSWORD}    learning

*** Keywords ***

Open Application
    [Arguments]    ${url}=${BASE_URL}    ${browser}=${DEFAULT_BROWSER}
    Open Browser    ${url}    ${browser}
    Maximize Browser Window
    Set Selenium Implicit Wait    ${TIMEOUT}

Close Application
    Close Browser




Verify Error Message
    [Arguments]    ${expected_message}
    Wait Until Element Is Visible    css=.div.alert.alert-danger     timeout=2s
    ${error_message}=    Get Text    css=.div.alert.alert-danger
    Should Be Equal As Strings    ${error_message}    ${expected_message}


wait until element is present on the page
    [Arguments]    ${locator}
    Wait Until Page Contains Element    ${locator}    

verify element is present on the page
    [Arguments]    ${locator}
    Element Should Be Visible    ${locator}
