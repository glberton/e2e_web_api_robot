
*** Settings ***
Documentation    Page Object for the application login page.

Resource         base_page.resource

Variables        ../../variables/messages.py


*** Variables ***
${USERNAME_INPUT}       id=username
${PASSWORD_INPUT}       id=password
${LOGIN_BUTTON}         id=submit-login
${FLASH_MESSAGE}        id=flash


*** Keywords ***
Navigate To Login Page
    [Documentation]    Navigates to the login page.

    Navigate To    /login
    Wait Until Element Is Visible    ${USERNAME_INPUT}


Login With Credentials
    [Documentation]    Submits the login form using the provided credentials.
    [Arguments]    ${username}    ${password}

    Log    Submitting login form for user "${username}"

    Input Text        ${USERNAME_INPUT}    ${username}
    Input Password    ${PASSWORD_INPUT}    ${password}

    Scroll Element To Center    ${LOGIN_BUTTON}

    Wait Until Element Is Enabled    ${LOGIN_BUTTON}

    Click Button    ${LOGIN_BUTTON}


Verify Login Success Message
    [Documentation]    Validates the successful login flash message.

    Wait Until Element Contains    ${FLASH_MESSAGE}    ${LOGIN_SUCCESS_MESSAGE}


Verify Invalid Username Message
    [Documentation]    Validates the invalid username flash message.

    Wait Until Element Contains    ${FLASH_MESSAGE}    ${LOGIN_INVALID_USERNAME_MESSAGE}


Verify Invalid Password Message
    [Documentation]    Validates the invalid password flash message.

    Wait Until Element Contains    ${FLASH_MESSAGE}    ${LOGIN_INVALID_PASSWORD_MESSAGE}
