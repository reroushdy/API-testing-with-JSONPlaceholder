*** Settings ***
Resource    ../../../resources/keywords/api_keywords.resource
Library     Collections


*** Test Cases ***

Negative Test - Requesting Nonexistent Post Returns 404
    [Documentation]
    ...    Intent:
    ...    Validate that requesting a resource that does not exist
    ...    returns a proper 404 status and does not expose unexpected data.
    [Tags]    api    negative

    Create API Session    jsonplaceholder

    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts/999999
    ...    404

    # Status correctness
    Response Status Should Be    ${response}    404

    # Body contract (JSONPlaceholder returns empty body or empty object)
    ${body}=    Set Variable    ${response.text}
    Should Be True    '${body}' == '' or '${body}' == '{}'


Negative Test - Create Post With Invalid Payload Shape
    [Documentation]
    ...    Intent:
    ...    Document API behavior when payload structure is invalid.
    ...    This test highlights that JSONPlaceholder does not strictly
    ...    validate input and may still accept malformed requests.
    [Tags]    api    negative    behavior-documentation

    Create API Session    jsonplaceholder

    ${payload}=    Create Dictionary
    ...    userId=INVALID
    ...    title=
    ...    body=

    ${response}=    POST On Session
    ...    jsonplaceholder
    ...    /posts
    ...    json=${payload}

    # Behavior observation (mock API may return 201 instead of 400)
    Should Be True    ${response.status_code} in [400, 201]

    Log    Observed status for invalid payload: ${response.status_code}    level=INFO


Negative Test - Invalid Post Payload Variants
    [Documentation]
    ...    Intent:
    ...    Validate API behavior across multiple malformed payload variants
    ...    using a data-driven approach. This test improves coverage without
    ...    duplicating test logic.
    [Tags]    api    negative    data-driven
    [Template]    Create Invalid Post

    {}                      Missing all fields
    {"title": "Only title"}    Missing userId and body
    {"userId": "abc"}          Invalid userId type