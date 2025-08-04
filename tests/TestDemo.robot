*** Settings ***
Documentation    To verify login functionality of the application
Library    SeleniumLibrary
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
   # Wait until it checks and displays error message
    Verify the error message

*** Keywords ***
Open the browser and navigate to the application
    Open Application

Fill the login form
    Fill Login Form    ${USERNAME}    ${PASSWORD}

#Wait until it checks and displays error message
 #   Wait Until Page Contains Element   css=div.alert.alert-danger    timeout=10s
 #   ${error_message} = get Text    css=div.alert.alert-danger

#Verify the error message
#    Verify Error Message    ${ERROR_MESSAGE}