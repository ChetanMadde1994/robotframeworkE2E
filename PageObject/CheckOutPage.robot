*** Settings ***
Documentation    Test cases to validate checkout functionality.
Library    SeleniumLibrary
Library    ../customLibrary/Hello.py
Resource    GenericResource.robot
Resource    LoginPage.robot


*** Keywords ***

Place Order
    [Documentation]    Place the order after adding items to the cart.
    Wait Until Element Is Visible    css=a[class="nav-link btn btn-primary"]
    Click Element        css=a[class="nav-link btn btn-primary"]
    Wait Until Element Is Visible    css=button[class="btn btn-success"]
    Click Button    css=button[class="btn btn-success"]
    Wait Until Element Is Visible    css=input#country
    Click Element    country
    Input Text    css=input#country    Ind
    Wait Until Element Is Visible    css=.suggestions > ul > li
    Click Element    css=.suggestions > ul > li
    Wait Until Element Is Visible    css=label[for='checkbox2']
    Click Element    css=label[for='checkbox2']
    Click Element    css=input[value='Purchase']
    Wait Until Element Is Visible    css=div[class="alert alert-success alert-dismissible"]
    ${message}=    Get Text    css=div[class="alert alert-success alert-dismissible"]
    Should Contain    ${message}     Thank you! Your order will be delivered in next few weeks :-).