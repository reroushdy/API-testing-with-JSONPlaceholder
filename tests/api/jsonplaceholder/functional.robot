*** Settings ***
Resource    ../../../resources/keywords/api_keywords.resource
Library     Collections

*** Test Cases ***
Functional Test - Validate Post Fields
    [Tags]    api    functional

    Create API Session    jsonplaceholder
    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts/1
    ...    200

    # 🔍 Log raw response body
    ${pretty}=    Evaluate    json.dumps(${response.json()}, indent=2)    json
    Log    ${pretty}

    ${json}=    Set Variable    ${response.json()}

    Validate Post Schema (Lite)    ${json}

    Dictionary Should Contain Key    ${json}    userId
    Dictionary Should Contain Key    ${json}    id
    Dictionary Should Contain Key    ${json}    title
    Dictionary Should Contain Key    ${json}    body

    Should Be Integer    ${json['userId']}
    Should Be Integer    ${json['id']}
    Should Be String     ${json['title']}
    Should Be String     ${json['body']}


Functional Test - Validate Posts List
    [Tags]    api    functional

    Create API Session    jsonplaceholder
    ${response}=    GET Endpoint Should Return Status
    ...    jsonplaceholder
    ...    /posts
    ...    200

    ${posts}=    Set Variable    ${response.json()}

    Should Be True    isinstance(${posts}, list)
    Should Be True    len(${posts}) > 0

    ${first_post}=    Get From List    ${posts}    0
    Validate Post Schema (Lite)    ${first_post}


Functional Test - Create New Post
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

    ${json}=    Set Variable    ${response.json()}

    Dictionary Should Contain Key    ${json}    id
    Dictionary Should Contain Key    ${json}    title
    Dictionary Should Contain Key    ${json}    body

    Should Be Integer    ${json['id']}
    Should Be String     ${json['title']}
    Should Be String     ${json['body']}