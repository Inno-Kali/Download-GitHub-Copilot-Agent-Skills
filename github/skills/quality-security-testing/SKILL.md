---
name: quality-security-testing
description: Test, review, debug and harden full-stack changes before delivery. Use for quality gates, test planning, security and release readiness.
---

# Quality, security and testing
1. Identify key user journeys, data trust boundaries and the repository's test levels before writing tests.
2. Cover unit, integration and end-to-end tests where appropriate; prefer deterministic, isolated tests with clear names.
3. Verify accessibility, responsive behaviour, input validation, authn/authz, cross-tenant access and secrets exposure.
4. Check dependencies with the repo's approved audit tools; do not report security as proven merely because one scanner passed.
5. Exercise unhappy paths: invalid input, network errors, timeouts, duplicate events, lack of permissions and empty data.
6. For CI, keep checks repeatable and avoid production credentials; ensure test data never exposes real personal information.
7. For each change, report commands executed, outcomes, skipped tests and residual risks. Never claim success for tests not run.
**Done when:** evidence supports the change and unresolved risks are disclosed.
