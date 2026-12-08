
*** Settings ***
Documentation    Frontend authentication test suite.
...              Covers login, secure area access, logout and invalid credentials.

Resource         ../resources/frontend/login_page.resource
Resource         ../resources/frontend/secure_page.resource

Test Setup       Open Application Browser
Test Teardown    Close Application Browser

Test Tags        frontend    authentication


*** Test Cases ***
Valid Login Creates Session And Returns Success Message
    [Documentation]    Verifies successful authentication and access to the secure area.

    Navigate To Login Page
    Login With Credentials    ${TEST_USERNAME}    ${TEST_PASSWORD}

    Verify Login Success Message
    Verify Secure Page


Authenticated User Can Access Secure Area
    [Documentation]    Verifies authenticated access to the protected page.

    Navigate To Login Page
    Login With Credentials    ${TEST_USERNAME}    ${TEST_PASSWORD}

    Navigate To Secure Page
    Verify Secure Page


Logout Invalidates Authentication Session
    [Documentation]    Verifies that the authentication session is invalidated after logout.

    Navigate To Login Page
    Login With Credentials    ${TEST_USERNAME}    ${TEST_PASSWORD}

    Verify Login Success Message
    Verify Secure Page

    Logout From Secure Page
    Verify Logout Success Message

    Attempt To Access Secure Page
    Verify Login Required Message


Invalid Username Is Rejected
    [Documentation]    Verifies that authentication fails with an invalid username.

    Navigate To Login Page
    Login With Credentials    invalid_user    wrong_password

    Verify Invalid Username Message


Invalid Password Is Rejected
    [Documentation]    Verifies that authentication fails with an invalid password.

    Navigate To Login Page
    Login With Credentials    ${TEST_USERNAME}    wrong_password

    Verify Invalid Password Message
