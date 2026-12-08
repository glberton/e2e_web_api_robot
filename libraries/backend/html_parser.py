import logging

from lxml import html
from lxml.etree import ParserError

logger = logging.getLogger(__name__)


def _parse_html(html_content: str):
    """Parses HTML content and returns the document tree."""

    if not html_content or not html_content.strip():
        logger.warning("Received empty HTML content.")
        return None

    try:
        return html.fromstring(html_content)

    except (ParserError, ValueError) as error:
        logger.warning(f"Failed to parse HTML response: {error}")
        return None


def extract_flash_message(html_content: str) -> str | None:
    """Extracts the flash message from the HTML response."""

    document = _parse_html(html_content)

    if document is None:
        return None

    messages = document.xpath('//*[@id="flash"]/b/text()')

    if messages:
        return messages[0].strip()

    logger.warning("Flash message element not found in response HTML.")
    return None


def has_logout_button(html_content: str) -> bool:
    """Checks whether the Logout button exists in the HTML response."""

    document = _parse_html(html_content)

    if document is None:
        return False

    logout_elements = document.xpath('//*[@class="icon-2x icon-signout"]/text()')

    return any(element.strip() == "Logout" for element in logout_elements)


def verify_flash_message(html_content: str, expected_message: str) -> None:
    """Validates the expected flash message."""

    actual_message = extract_flash_message(html_content)

    if actual_message is None:
        raise AssertionError(
            "Flash message element was not found in HTML response."
        )

    if actual_message != expected_message:
        raise AssertionError(f"Unexpected flash message. Expected: '{expected_message}'. \
                                Actual: '{actual_message}'.")


def verify_logout_button(html_content: str) -> None:
    """Validates the presence of the Logout button."""

    if not has_logout_button(html_content):
        raise AssertionError("Logout button was not found in HTML response.")
