*** Settings ***
Documentation    Test cases to validate login functionality with different credentials.
Library    SeleniumLibrary
Library    customLibrary/Hello.py
Test Template    Validate Login with Valid Credentials
Resource    Resource.robot

*** Variables ***
${BASE_URL}    https://rahulshettyacademy.com/loginpagePractise/
${DEFAULT_BROWSER}    Chrome
${TIMEOUT}    5s

*** Test Cases ***    username    password
Invalid UserName    rahulshettyacademy_invalid    learning
Invalid Password    rahulshettyacademy    learning_invalid
Valid Credentials    rahulshettyacademy    learning

*** Keywords ***
Validate Login with Valid Credentials
    [Arguments]    ${username}    @{password}
    [Documentation]    Test case to validate login with valid credentials.
    Open Application    ${BASE_URL}    ${DEFAULT_BROWSER}
    Fill Login Form    ${username}    ${password}
    Greet
    
