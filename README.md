# API testing with JSONPlaceholder

## Description
A project as a part of a course in API automation testing. 

## Project Status 
In progress - developing the basics 

### Purpose 
Testing APIs as part of a process of learning about (the basic structure):
```
🔹 1. Endpoint (The Address)
https://api.example.com/users/123
This answers:
	•	What resource am I interacting with?
🔹 2. HTTP Method (The Verb)
GET - Retrieve data - Read
POST - Create new data - Submit
PUT - Replace existing data - Overwrite
PATCH - Update part of data - Edit
DELETE - Remove data - Trash
🔹 3. Headers (The Instructions)
Headers carry metadata.
Common examples:
	•	Authentication tokens
	•	Content type
	•	API version
	•	Accept format
🔹 4. Body (The Payload)
The body is the actual data sent with the request.
Used mainly with:
	•	POST
	•	PUT
	•	PATCH
eg:
{
  "username": "standard_user",
  "password": "secret_sauce"
}
```

### Structure 
```
api-automation/
│
├── tests/
│   └── api/
│       └── reqres/
│           ├── smoke.robot           # Health & availability
│           ├── functional.robot      # Validate response fields and types 
│           ├── negative.robot        # Invalid requests fail correctly
│
├── resources/
│   ├── keywords/
│   │   └── api_keywords.resource
│   │
│   └── config/
│       ├── env_JSONPlaceholder.robot
│       └── headers.robot
│
├── reports/
│   └── api/
│
├── README.md
├── TRACEABILITY.md 
├── requirements.txt
└── .gitignore
```

### Test Cases 
```
🔹 Smoke Test
Purpose:
	•	“Is the API alive?”
Checks:
	•	Endpoint reachable
	•	Basic GET works
	•	GET /posts → 200

🔹 Functional Test
Purpose:
	•	“Does the API do what it promises?”
Checks:
	•	Correct data returned
	•	Valid requests succeed
    •	GET /posts/{id} → validate schema 200
	•	POST /posts → validate creation response 201
	•	Validate response fields and types

🔹 Negative / Error Handling Test
Purpose:
	•	“Does the API fail properly?”
Checks:
	•	Missing fields
	•	Invalid input
	•	Unauthorized access
	•	Boundary conditions
    •	GET /posts/invalid → 404
	•	POST /posts with bad payload → 400
```

### Tools & tech stack
```
	•	Robot Framework
	•	RequestsLibrary
	•	Python
	•	JSON APIs
	•	Git
```