*** Settings ***
Resource    ../../../resources/keywords/api_keywords.resource
Library     Collections

*** Test Cases ***

UX Test - Collection Endpoint Is Easy To Consume
    [Documentation]
    ...    Acceptance Criteria:
    ...    AC-UX-001, AC-UX-004, AC-UX-005
    ...    Verifies that a developer can call the posts collection
    ...    and immediately receive usable JSON data.
    [Tags]    api    ux    usability

    Create API Session    jsonplaceholder

    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts
    ...    200

    # Content type is correct
    Should Contain    ${response.headers['Content-Type']}    application/json

    # Top-level structure is predictable (collection endpoint returns a list)
    ${posts}=    Set Variable    ${response.json()}
    Should Be True    isinstance(${posts}, list)

    # List is non-empty
    ${count}=    Get Length    ${posts}
    Should Be True    ${count} > 0

    Log    Posts endpoint returned ${count} items without parameters    level=INFO


UX Test - Single Resource Has Predictable Shape
    [Documentation]
    ...    Acceptance Criteria:
    ...    AC-UX-001, AC-UX-005
    ...    Verifies that retrieving a single post returns
    ...    a stable and predictable object structure.
    [Tags]    api    ux    usability

    Create API Session    jsonplaceholder

    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts/1
    ...    200

    # Content type is consistent across endpoints
    Should Contain    ${response.headers['Content-Type']}    application/json

    ${json}=    Set Variable    ${response.json()}
    Validate Post Schema (Lite)    ${json}


UX Test - Missing Resource Fails Cleanly
    [Documentation]
    ...    Acceptance Criteria:
    ...    AC-UX-002, AC-UX-003
    ...    Verifies that requesting a missing resource
    ...    does not return misleading or partial data.
    [Tags]    api    ux    usability

    Create API Session    jsonplaceholder

    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts/999999
    ...    404

    ${body}=    Set Variable    ${response.text}
    Should Be True    '${body}' == '' or '${body}' == '{}'

    Log    Missing resource returned clean 404 with empty body    level=INFO