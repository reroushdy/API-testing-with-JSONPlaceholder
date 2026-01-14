# API Testing with JSONPlaceholder

## Description
A hands-on API automation project using JSONPlaceholder to practice core API testing concepts, including contract validation, error handling, and response behavior.

### Project Status 
In progress — core API testing patterns implemented; continuing to refine assertions and negative coverage

### Purpose 
This project focuses on understanding and validating the fundamental components of an HTTP API request/response cycle:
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

### API Usability & Reliability Acceptance Criteria
In this context, usability refers to developer-facing API behavior, not a graphical user interface.
```
AC-UX-001 — Predictable responses
	•	Responses follow consistent structure across endpoints
	•	Same fields appear where expected

AC-UX-002 — Clear status signaling
	•	Success uses 2xx codes
	•	Client errors use 4xx
	•	Server failures are distinguishable (5xx)

AC-UX-003 — Helpful failure behavior
	•	Errors do not return misleading success codes
	•	Error responses are empty or clearly invalid (no partial data)

AC-UX-004 — Reasonable defaults
	•	GET collection endpoints return data without parameters
	•	Returned collections are non-empty

AC-UX-005 — Developer-friendly contracts
	•	Content-Type is correct and consistent
	•	JSON is parseable on success
	•	Top-level structure is stable (list vs object)
```

### File Structure 
```
api-automation/
│
├── tests/
│   └── api/
│       └── reqres/
│           ├── smoke.robot           # Health & availability
│           ├── functional.robot      # Validate response fields and types 
│           ├── negative.robot        # Invalid requests fail correctly
│           └── usability.robot       # Reliability and usablity 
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

🔹 Usability and Reliability 
Purpose:
	•	“Can I reliably consume this?”
Checks:
	•	Consistency across endpoints
	•	Response structure
	•	Failure predictability

```

### Tools & tech stack
```
	•	Robot Framework
	•	RequestsLibrary
	•	Python
	•	RESTful JSON APIs
	•	Git
```

## Learning Focus
This project prioritizes correctness, clarity, and test intent over volume. Each test is written to reflect a specific API risk or contract expectation rather than exhaustive endpoint coverage.