
*** Settings ***
Documentation    Base resource for shared browser operations and navigation.

Library          SeleniumLibrary
Library          String
Variables        ../../variables/config.py


*** Keywords ***
Is Headless Enabled
    ${value}=    Convert To Lower Case    ${HEADLESS}
    ${value}=    Convert To String    ${value}
    ${result}=    Evaluate    $value in ('true', '1', 'yes', 'on')
    RETURN    ${result}


Open Application Browser
    [Documentation]    Opens the application using browser-specific options.

    ${browser_lower}=    Convert To Lower Case    ${BROWSER}
    ${options}=    Set Variable    ${None}

    IF    '${browser_lower}' in ('chrome', 'edge')
        IF    '${browser_lower}' == 'chrome'
            ${options}=    Evaluate    sys.modules['selenium.webdriver'].ChromeOptions()    modules=sys
        ELSE IF    '${browser_lower}' == 'edge'
            ${options}=    Evaluate    sys.modules['selenium.webdriver'].EdgeOptions()    modules=sys
        END

        ${prefs}=    Create Dictionary
        ...    credentials_enable_service=${False}
        ...    profile.password_manager_enabled=${False}
        ...    profile.password_manager_leak_detection=${False}

        Call Method    ${options}    add_experimental_option    prefs    ${prefs}

    ELSE IF    '${browser_lower}' == 'firefox'
        ${options}=    Evaluate    sys.modules['selenium.webdriver'].FirefoxOptions()    modules=sys

        Call Method    ${options}    set_preference    signon.rememberSignons    ${False}
        Call Method    ${options}    set_preference    signon.autofillForms    ${False}
    END

    Call Method    ${options}    set_capability    pageLoadStrategy    eager

    ${is_headless}=    Is Headless Enabled

    IF    ${is_headless}
        IF    '${browser_lower}' in ('chrome', 'edge')
            Evaluate    $options.add_argument("--headless")
            Evaluate    $options.add_argument("--window-size=1920,1080")
        ELSE IF    '${browser_lower}' == 'firefox'
            Evaluate    $options.add_argument("-headless")
        END
    END

    Open Browser    about:blank    ${BROWSER}    options=${options}

    IF    not ${is_headless}
        Maximize Browser Window
    END

    Set Selenium Timeout    ${EXPLICIT_WAIT}
    Set Selenium Implicit Wait    ${IMPLICIT_WAIT}

    Go To    ${APP_BASE_URL}

    Log    Browser opened successfully using ${BROWSER}.


Close Application Browser
    [Documentation]    Closes all browser instances.

    Close All Browsers
    Log    Browser session closed.


Navigate To
    [Documentation]    Navigates to an application page.
    [Arguments]    ${path}

    ${target_url}=    Set Variable    ${APP_BASE_URL}/${path.lstrip('/')}
    Log    Navigating to ${target_url}

    Go To    ${target_url}


Scroll Element To Center
    [Documentation]    Scrolls an element to the center of the viewport.
    [Arguments]    ${locator}

    Wait Until Element Is Visible    ${locator}

    ${element}=    Get WebElement    ${locator}

    Execute JavaScript
    ...    arguments[0].scrollIntoView({
    ...        block: 'center',
    ...        behavior: 'instant'
    ...    });
    ...    ARGUMENTS    ${element}
