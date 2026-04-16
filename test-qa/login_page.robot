*** Settings ***
Library    SeleniumLibrary
Resource   resource.robot

*** Keywords ***
Open Browser To Login Page
    Open Browser    ${BASE_URL}    chrome
    Maximize Browser Window

    # wait for login form
    Wait Until Element Is Visible    ${LOGIN_FORM}    10s

Login With Valid Credentials
    # input username, password
    Input Text    ${USERNAME_FIELD}    ${USERNAME}
    Input Text    ${PASSWORD_FIELD}    ${PASSWORD}

    # click login
    Wait Until Element Is Enabled    ${LOGIN_BUTTON}    10s
    Click Button    ${LOGIN_BUTTON}

Verify Login Success
    # wait for dashboard
    Wait Until Element Is Visible    ${DASHBOARD}    10s

    # assertion
    Location Should Contain    /dashboard
    Element Should Be Visible    ${DASHBOARD}

    Close Browser