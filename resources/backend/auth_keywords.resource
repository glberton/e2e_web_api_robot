
*** Settings ***
Documentation    Reusable keywords for API authentication and session management.

Library          RequestsLibrary
Library          ../../libraries/backend/html_parser.py

Variables        ../../variables/config.py
Variables        ../../variables/messages.py


*** Keywords ***
Create Authentication Session
    [Documentation]    Creates an independent HTTP session for authentication tests.
    Create Session    alias=auth    url=${APP_BASE_URL}    verify=${True}


Close Authentication Session
    [Documentation]    Closes all active HTTP sessions.
    Delete All Sessions


Login Via API
    [Documentation]    Submits authentication credentials.
    [Arguments]    ${username}    ${password}

    ${form_data}=    Create Dictionary    username=${username}    password=${password}

    ${response}=    POST On Session    alias=auth    url=/authenticate    data=${form_data}
    ...                                expected_status=any

    RETURN    ${response}


Get Secure Page Via API
    [Documentation]    Requests the protected secure area.
    ${response}=    GET On Session    alias=auth    url=/secure    expected_status=any

    RETURN    ${response}


Logout Via API
    [Documentation]    Invalidates the current authentication session.
    ${response}=    GET On Session    alias=auth    url=/logout    expected_status=any

    RETURN    ${response}


Verify Successful Login Response
    [Documentation]    Validates successful authentication response.
    [Arguments]    ${response}

    Should Be True    ${response.status_code} in (200, 302)    msg=Unexpected HTTP status: ${response.status_code}
    Verify Flash Message    ${response.text}    ${LOGIN_SUCCESS_MESSAGE}


Verify Logout Response
    [Documentation]    Validates successful logout response.
    [Arguments]    ${response}

    Should Be True    ${response.status_code} in (200, 302)    msg=Unexpected HTTP status: ${response.status_code}


Verify Invalid Username Response
    [Documentation]    Validates authentication failure for invalid username.
    [Arguments]    ${response}

    Should Be True    ${response.status_code} in (200, 401)    msg=Unexpected HTTP status: ${response.status_code}
    Verify Flash Message    ${response.text}    ${LOGIN_INVALID_USERNAME_MESSAGE}


Verify Invalid Password Response
    [Documentation]    Validates authentication failure for invalid password.
    [Arguments]    ${response}

    Should Be True    ${response.status_code} in (200, 401)    msg=Unexpected HTTP status: ${response.status_code}
    Verify Flash Message    ${response.text}    ${LOGIN_INVALID_PASSWORD_MESSAGE}


Verify Logout Required Response
    [Documentation]    Validates access restriction for unauthenticated users.
    [Arguments]    ${response}

    Verify Flash Message    ${response.text}    ${LOGOUT_REQUIRED_MESSAGE}

Verify Secure Page Response
    [Documentation]    Validates authenticated access to the secure area.
    [Arguments]    ${response}

    Status Should Be    200    ${response}
    Verify Logout Button    ${response.text}
