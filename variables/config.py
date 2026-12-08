import os


def get_bool(value, default=False):
    if isinstance(value, bool):
        return value

    if value is None:
        return default

    value = str(value).strip().lower()

    if value in ("true", "1", "yes", "on"):
        return True

    if value in ("false", "0", "no", "off"):
        return False

    raise ValueError(f"Invalid boolean value: {value}")


# Application configuration
APP_BASE_URL = os.getenv('APP_BASE_URL', 'https://practice.expandtesting.com').rstrip('/')


# Authentication credentials
TEST_USERNAME = os.getenv('TEST_USERNAME', 'practice')
TEST_PASSWORD = os.getenv('TEST_PASSWORD', 'SuperSecretPassword!')


# Application endpoints
ENDPOINTS = {
    'base': APP_BASE_URL,
    'authenticate': f'{APP_BASE_URL}/authenticate',
    'login': f'{APP_BASE_URL}/login',
    'secure': f'{APP_BASE_URL}/secure',
    'logout': f'{APP_BASE_URL}/logout',
}


# Browser configuration
BROWSER = os.getenv('BROWSER', 'chrome').lower()

HEADLESS = get_bool(os.getenv("HEADLESS"), default=False)

IMPLICIT_WAIT = int(os.getenv('IMPLICIT_WAIT', '0'))
EXPLICIT_WAIT = int(os.getenv('EXPLICIT_WAIT', '10'))
