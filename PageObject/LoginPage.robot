
*** Settings ***


*** Keywords ***
Fill Login Form
    [Arguments]    ${username}    ${password}
    Input Text    id=username    ${username}
    Input Text    id=password    ${password}
    Click Button    id=signInBtn
