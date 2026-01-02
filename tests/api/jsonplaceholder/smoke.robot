*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   ../../../resources/keywords/api_keywords.resource

*** Variables ***
${BASE_URL}    https://jsonplaceholder.typicode.com

*** Test Cases ***
Smoke Test - Get Posts
    [Tags]    smoke    api

    Create API Session    jsonplaceholder   

    ${response}=    GET On Session    jsonplaceholder    /posts

    # Status code
    Response Status Should Be    ${response}    200

    # Response is JSON
    ${json}=    Set Variable    ${response.json()}
    Should Not Be Empty    ${json}

    # Response is a list
    Should Be True    isinstance(${json}, list)

    # Validate first item structure
    ${first_post}=    Get From List    ${json}    0
    Dictionary Should Contain Key    ${first_post}    userId
    Dictionary Should Contain Key    ${first_post}    id
    Dictionary Should Contain Key    ${first_post}    title
    Dictionary Should Contain Key    ${first_post}    body