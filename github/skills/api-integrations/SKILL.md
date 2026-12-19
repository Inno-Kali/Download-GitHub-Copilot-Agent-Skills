---
name: api-integrations
description: Integrate REST, GraphQL, webhook and third-party APIs safely, including auth, pagination, retries and versioning. Use whenever connecting services.
---

# API integrations
1. Read the current official API specification and the repository's existing client before coding. Do not invent endpoints, scopes, fields or quotas.
2. Record base URL, environment separation, auth flow, request/response schema, pagination, rate limits and expected failure codes.
3. Store secrets only in approved environment/secret stores; never commit tokens or print them in logs.
4. Use explicit timeouts, retry with backoff and jitter only when idempotent/safe, and provide rate-limit handling where documented.
5. Validate remote data and normalise external errors at the boundary. Verify webhook signatures and replay protection when supported.
6. Protect against duplicate event delivery with idempotency keys or deduplication storage.
7. Add contract tests with fixtures and mocked failures; use a sandbox for real integration tests if provided.
8. Document setup, scopes, secret names, permission requirements and how to rotate credentials.
**Done when:** the integration fails safely, is observable and has tested error handling.
