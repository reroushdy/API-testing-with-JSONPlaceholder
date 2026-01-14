*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   ../config/env_JSONPlaceholder.robot
Resource   ../config/headers.robot

*** Keywords ***
Create API Session
    [Arguments]    ${alias}
    Create Session
    ...    ${alias}
    ...    ${BASE_URL}
    ...    headers=${DEFAULT_HEADERS}
    ...    verify=${True}

 GET Endpoint Should Return Status
    [Arguments]    ${alias}    ${endpoint}    ${expected_status}
    ${response}=    GET On Session
    ...    ${alias}
    ...    ${endpoint}
    ...    expected_status=${expected_status}
    RETURN    ${response}

Response Should Contain Key
    [Arguments]    ${response}    ${key}
    Dictionary Should Contain Key    ${response.json()}    ${key}

Response Status Should Be
    [Arguments]    ${response}    ${expected_status}
    Should Be Equal As Integers    ${response.status_code}    ${expected_status}

Should Be String
    [Arguments]    ${value}
    ${is_string}=    Evaluate    isinstance($value, str)
    Should Be True    ${is_string}

Should Be Integer
    [Arguments]    ${value}
    ${is_int}=    Evaluate    isinstance(${value}, int)
    Should Be True    ${is_int}

Validate Post Schema (Lite)
    [Arguments]    ${post}

    # Required keys
    Dictionary Should Contain Key    ${post}    userId
    Dictionary Should Contain Key    ${post}    id
    Dictionary Should Contain Key    ${post}    title
    Dictionary Should Contain Key    ${post}    body

    # Type validation
    Should Be Integer    ${post['userId']}
    Should Be Integer    ${post['id']}
    Should Be String     ${post['title']}
    Should Be String     ${post['body']}

Get Invalid Post Should Return 404
    [Arguments]    ${post_id}

    Create API Session    jsonplaceholder
    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts/${post_id}
    ...    404

    ${json}=    Set Variable    ${response.json()}
    Log    Invalid ID ${post_id} response: ${json}    level=INFO

Create Invalid Post
    [Arguments]    ${payload}    ${description}

    Log    Running invalid payload case: ${description}    level=INFO

    ${response}=    POST On Session
    ...    jsonplaceholder
    ...    /posts
    ...    json=${payload}
    ...    expected_status=ANY

    Should Be True    ${response.status_code} >= 400

    Log    Status: ${response.status_code}    level=INFO
    Log    Body: ${response.text}             level=INFO

Get Response Body Safely
    [Arguments]    ${response}

    ${body}=    Set Variable    ${response.text}
    Log    Raw response body: ${body}    level=INFO

    ${is_json}=    Run Keyword And Return Status
    ...    Evaluate    ${body}.startswith('{') or ${body}.startswith('[')

    IF    ${is_json}
        ${parsed}=    Evaluate    json.loads(${body})    json
        RETURN    ${parsed}
    END

    RETURN    ${body}