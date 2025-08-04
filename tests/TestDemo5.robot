*** Settings ***
Documentation    Test cases to validate login functionality with different credentials from csv file
Library    SeleniumLibrary
Library    DataDriver    file=Data.csv    encoding=UTF-8
Resource    Resource.robot
Test Template    Validate Login with Valid Credentials


*** Variables ***
${BASE_URL}    https://rahulshettyacademy.com/loginpagePractise/
${DEFAULT_BROWSER}    Chrome
${TIMEOUT}    5s

*** Test Cases ***
Login with user ${username} and password ${password}    abc    xyz


*** Keywords ***
Validate Login with Valid Credentials
    [Arguments]    ${username}    ${password}
    [Documentation]    Test case to validate login with valid credentials.
    Open Application    ${BASE_URL}    ${DEFAULT_BROWSER}
    Fill Login Form    ${username}    ${password}

    
