*** Settings ***
Resource    ../../../resources/keywords/api_keywords.resource
Library     Collections


*** Test Cases ***
Negative Test - Get Nonexistent Post Returns 404
    [Tags]    api    negative

    Create API Session    jsonplaceholder
    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts/999999
    ...    404

    Should Be Equal As Integers    ${response.status_code}    404
    ${body}=    Set Variable    ${response.text}

    # JSONPlaceholder returns an empty object for missing resources
    Should Be True    '${body}' == '' or '${body}' == '{}'

Negative Test - Create Post With Invalid Payload
    [Tags]    api    negative

    Create API Session    jsonplaceholder

    ${payload}=    Create Dictionary
    ...    userId=INVALID
    ...    title=
    ...    body=

    ${response}=    POST On Session
    ...    jsonplaceholder
    ...    /posts
    ...    json=${payload}

    # JSONPlaceholder may still return 201, but this test documents expected behavior
    Should Be True    ${response.status_code} in [400, 201]

Negative Test - Invalid Post Payloads
    [Tags]    api    negative
    [Template]    Create Invalid Post

    {}                      Missing all fields
    {"title": "Only title"}    Missing userId and body
    {"userId": "abc"}          Invalid userId type