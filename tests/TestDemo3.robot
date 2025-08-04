*** Settings ***
Documentation    Test cases to navigate to the child window and grab the text from it.
Library    SeleniumLibrary
Library    String
Library    Collections
Resource    Resource.robot
Test Setup    Open Application
Test Teardown    Close Application


*** Test Cases ***
Validate Child Window Functionality
    Fill Login Form    ${USERNAME}    ${PASSWORD}
    Click Element    css:a[class='blinkingText']
    Switch Window    NEW
    Title Should Be    RS Academy
    ${actual_text}    Get Text    //a[@href = 'mailto:mentor@rahulshettyacademy.com']
    log   ${actual_text}
    Switch Window    MAIN
    Title Should Be    LoginPage Practise | Rahul Shetty Academy



