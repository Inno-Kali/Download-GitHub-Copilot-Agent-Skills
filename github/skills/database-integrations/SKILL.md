---
name: database-integrations
description: Design and integrate SQL or NoSQL databases, schemas, queries, ORM usage, migrations, transactions and backups. Use for any persistence change.
---

# Database integrations
1. Inspect the selected database engine, ORM, schema, migration tool and deployment practices. Do not assume Postgres or MongoDB.
2. Define query/access patterns and relationships before schema changes. Use explicit constraints, indexes and sane defaults.
3. Treat migrations as versioned code. Prefer expand-and-contract for live systems and avoid destructive changes without approval and backup planning.
4. Parameterise queries; never concatenate untrusted SQL. Protect credentials with runtime secrets and least-privilege identities.
5. Use transactions for atomic work and explicit isolation decisions when concurrency matters; avoid N+1 access and unbounded result sets.
6. Document data retention, privacy, restore process and rollback limitations. Never run production data cleanup or schema drops without explicit approval.
7. Test migrations against disposable database instances and check performance with realistic query plans when available.
8. Verify connection pool limits, TLS settings, health checks and failure handling.
**Done when:** schema, migration, rollback/forward recovery and query behaviour are verified.
