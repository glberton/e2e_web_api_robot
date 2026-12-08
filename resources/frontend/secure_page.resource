
*** Settings ***
Documentation    Page Object for the authenticated secure area.

Resource         base_page.resource

Variables        ../../variables/messages.py


*** Variables ***
${LOGOUT_BUTTON}        css:a[href="/logout"]
${FLASH_MESSAGE}        id=flash


*** Keywords ***
Navigate To Secure Page
    [Documentation]    Navigates to the protected secure area.

    Navigate To    /secure

    Wait Until Location Contains    /secure
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}


Attempt To Access Secure Page
    [Documentation]    Attempts to access the secure area without authentication.

    Navigate To    /secure
    Wait Until Location Contains    /login


Verify Secure Page
    [Documentation]    Validates that the authenticated user can access the secure area.

    Title Should Be    ${SECURE_PAGE_TITLE}
    Wait Until Element Is Visible    ${LOGOUT_BUTTON}


Logout From Secure Page
    [Documentation]    Logs out the currently authenticated user.

    Log    Logging out from the secure area.

    Scroll Element To Center    ${LOGOUT_BUTTON}

    Wait Until Element Is Enabled    ${LOGOUT_BUTTON}

    Click Link    ${LOGOUT_BUTTON}


Verify Logout Success Message
    [Documentation]    Validates the successful logout flash message.

    Wait Until Element Contains    ${FLASH_MESSAGE}    ${LOGOUT_SUCCESS_MESSAGE}


Verify Login Required Message
    [Documentation]    Validates the message displayed when accessing the secure area without authentication.

    Wait Until Element Contains    ${FLASH_MESSAGE}    ${LOGOUT_REQUIRED_MESSAGE}
