*** Settings ***
Resource    ../../../resources/keywords/api_keywords.resource
Library     Collections

*** Test Cases ***

Functional Test - Retrieve Single Post Correctly
    [Documentation]
    ...    Intent:
    ...    Validate that a single post can be retrieved by ID,
    ...    returns correct data, and conforms to the post contract.
    [Tags]    api    functional

    Create API Session    jsonplaceholder

    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts/1
    ...    200

    ${post}=    Set Variable    ${response.json()}

    # Contract validation
    Validate Post Schema (Lite)    ${post}

    # Functional correctness
    Should Be Equal As Integers    ${post['id']}    1


Functional Test - Retrieve Posts Collection
    [Documentation]
    ...    Intent:
    ...    Validate that the posts collection endpoint returns
    ...    a non-empty list and representative items follow the contract.
    [Tags]    api    functional

    Create API Session    jsonplaceholder

    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts
    ...    200

    ${posts}=    Set Variable    ${response.json()}

    # Top-level structure
    Should Be True    isinstance(${posts}, list)
    Should Be True    len(${posts}) > 0

    # Representative contract check
    ${first_post}=    Get From List    ${posts}    0
    Validate Post Schema (Lite)    ${first_post}


Functional Test - Create New Post Successfully
    [Documentation]
    ...    Intent:
    ...    Validate that a valid POST request is accepted
    ...    and returns a correctly structured response.
    [Tags]    api    functional

    Create API Session    jsonplaceholder

    ${payload}=    Create Dictionary
    ...    userId=1
    ...    title=Robot Framework API Test
    ...    body=Learning POST requests

    ${response}=    POST On Session
    ...    jsonplaceholder
    ...    /posts
    ...    json=${payload}

    Response Status Should Be    ${response}    201

    ${post}=    Set Variable    ${response.json()}

    # Contract validation
    Validate Post Schema (Lite)    ${post}

    # Functional signal (mock API behavior)
    Should Be True    ${post['id']} > 0


Functional Test - Response Content-Type Is JSON
    [Documentation]
    ...    Intent:
    ...    Validate that API responses declare JSON content,
    ...    ensuring compatibility with consumers and tooling.
    [Tags]    api    functional    contract

    Create API Session    jsonplaceholder

    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts
    ...    200

    Should Contain    ${response.headers['Content-Type']}    application/json