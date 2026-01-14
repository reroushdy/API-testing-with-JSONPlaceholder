*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   ../../../resources/keywords/api_keywords.resource

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Smoke Test - Get Posts
    [Documentation]
    ...    Verifies that the posts endpoint is reachable, responds successfully,
    ...    and returns a non-empty list of posts with expected structure.
    [Tags]    smoke    api

    Create API Session    jsonplaceholder

    ${response}=    GET On Session    jsonplaceholder    /posts

    # Status code
    Response Status Should Be    ${response}    200

    # Contract: response should be JSON
    Should Contain    ${response.headers['Content-Type']}    application/json

    ${json}=    Set Variable    ${response.json()}

    # Contract: top-level structure
    Should Be True    isinstance(${json}, list)

    # Response contains data
    ${count}=    Get Length    ${json}
    Should Be True    ${count} > 0
    Log    Retrieved ${count} posts from /posts endpoint    level=INFO

    # Validate representative item contract
    ${first_post}=    Get From List    ${json}    0
    Validate Post Schema (Lite)    ${first_post}