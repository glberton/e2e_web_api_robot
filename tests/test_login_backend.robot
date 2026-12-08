
*** Settings ***
Documentation    API authentication and session-cookie test suite.
...              Covers login, secure area access, logout and invalid credentials.

Resource         ../resources/backend/auth_keywords.resource

Test Setup       Create Authentication Session
Test Teardown    Close Authentication Session

Test Tags        backend    authentication


*** Test Cases ***
Valid Login Creates Session And Returns Success Message
    [Documentation]    Verifies successful authentication and session cookie creation.

    ${response}=    Login Via API    ${TEST_USERNAME}    ${TEST_PASSWORD}
    Verify Successful Login Response    ${response}

    ${cookie_count}=    Get Length    ${response.cookies}
    Should Be True    ${cookie_count} > 0    msg=Session cookie was not created after successful login.


Authenticated User Can Access Secure Area
    [Documentation]    Verifies authenticated access to the protected endpoint.

    ${login_response}=    Login Via API    ${TEST_USERNAME}    ${TEST_PASSWORD}
    Verify Successful Login Response    ${login_response}

    ${secure_response}=    Get Secure Page Via API
    Verify Secure Page Response    ${secure_response}


Logout Invalidates Authentication Session
    [Documentation]    Verifies that the session is invalidated after logout.

    ${login_response}=    Login Via API    ${TEST_USERNAME}    ${TEST_PASSWORD}
    Verify Successful Login Response    ${login_response}

    ${logout_response}=    Logout Via API
    Verify Logout Response    ${logout_response}

    ${secure_response}=    Get Secure Page Via API
    Verify Logout Required Response    ${secure_response}


Invalid Username Is Rejected
    [Documentation]    Verifies that authentication fails with an invalid username.

    ${response}=    Login Via API    invalid_user    wrong_password
    Verify Invalid Username Response    ${response}


Invalid Password Is Rejected
    [Documentation]    Verifies that authentication fails with an invalid password.

    ${response}=    Login Via API    ${TEST_USERNAME}    wrong_password
    Verify Invalid Password Response    ${response}
