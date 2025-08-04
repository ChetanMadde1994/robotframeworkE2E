*** Settings ***
Documentation    Add items to cart and proceed to checkout.
Library    SeleniumLibrary
Library    ../customLibrary/Hello.py
Resource    ../PageObject/GenericResource.robot
Resource    ../PageObject/LoginPage.robot
Resource    ../PageObject/CheckOutPage.robot
Test Setup    Open Application
Test Teardown    Close Application

*** Variables ***
${BASE_URL}    https://rahulshettyacademy.com/loginpagePractise/
${DEFAULT_BROWSER}    Firefox
${TIMEOUT}    5s
@{listOfProducts}    iphone X

*** Test Cases ***
Validate Login with Valid Credentials
    [Tags]    Smoke
    Validate Login with Valid Credentials



*** Keywords ***
Validate Login with Valid Credentials
   [Documentation]    Test case to validate login with valid credentials.
    Open Application        ${BASE_URL}    ${DEFAULT_BROWSER}
    Fill Login Form    ${username}    ${password}
    Add Items To Cart And Checkout    ${listOfProducts}
    Sleep    2s
    Place Order



    

