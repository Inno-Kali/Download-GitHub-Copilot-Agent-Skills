---
name: backend-services
description: Design, build and maintain backend endpoints, services, authentication, validation, jobs and observability. Use for backend architecture or server-side code.
---

# Backend services
1. Discover language, framework, runtime, dependency injection, data models and existing patterns. Keep the implementation idiomatic.
2. Define request/response schemas, explicit validation, authentication, authorisation and clear error semantics before coding.
3. Keep domain logic independent of transport; isolate integrations behind testable interfaces when appropriate.
4. Use bounded timeouts, cancellation, concurrency controls, idempotency and retries only for safe operations. Avoid unbounded queues and expensive N+1 calls.
5. Log structured diagnostic context without tokens, passwords, personal data or sensitive payloads. Add metrics/traces consistent with the repository.
6. Apply least privilege and secure defaults; validate inputs on the server even if a frontend validates them.
7. Maintain backward compatibility where feasible; document breaking changes and migration needs.
8. Test happy path, malformed input, unauthorised/forbidden cases, dependencies failing and concurrency-sensitive paths.
**Done when:** endpoint contracts, failure modes, security boundaries and verification are documented.
