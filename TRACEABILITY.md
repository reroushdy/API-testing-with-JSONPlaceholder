# TRACEABILITY (Learning Artifact)

> This file is a **learning artifact**, not a formal compliance document.
> Its purpose is to demonstrate how API risks, expectations, and test intent
> are mapped during the process of learning API testing fundamentals.

---

## Why This Exists

In real-world projects, traceability is often informal or embedded in tickets and discussions.
For this project, a lightweight traceability model is used to practice:

- Mapping **API expectations → test intent**
- Understanding **coverage vs risk**
- Avoiding “random” or redundant tests

---

## High-Level Coverage Mapping

### Smoke Tests — Availability & Contracts
**Intent:** Detect immediate API failure  
- Endpoint reachable
- Correct status codes (2xx)
- JSON responses
- Stable top-level structure

Covered by:
- `smoke.robot`

---

### Functional Tests — Expected Behavior
**Intent:** Verify the API behaves as documented  
- Valid requests succeed
- Response fields exist
- Field types are correct
- Creation endpoints return expected results

Covered by:
- `functional.robot`

---

### Negative Tests — Failure Behavior
**Intent:** Ensure incorrect usage fails predictably  
- Invalid IDs return 404
- Bad payloads do not silently succeed
- Error behavior is consistent

Covered by:
- `negative.robot`

---

### Usability / Reliability Checks
**Intent:** Evaluate developer experience of the API  
- Clear status signaling
- Predictable contracts
- Parseable responses
- Reasonable defaults

Covered by:
- `usability.robot`

---

## Notes

- Requirements are intentionally lightweight and inferred
- JSONPlaceholder is a mock API; some failures are tolerated or documented
- This mapping will evolve as test depth increases

---