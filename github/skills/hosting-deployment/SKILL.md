---
name: hosting-deployment
description: Prepare hosting, containers, CI/CD pipelines, environment configuration, release, smoke checks and rollback. Use when deploying or configuring hosting.
---

# Hosting and deployment
1. Inspect deployment target (for example, Vercel, Netlify, Azure, AWS, Fly.io, Kubernetes or VPS) and chosen runtime. Do not invent a hosting provider.
2. Identify environments, build output, start command, health endpoint, secrets, network connectivity, database migration order and domain/TLS rules.
3. Prefer reproducible lockfile-based builds, immutable release identifiers and least-privilege credentials.
4. Require explicit approval before production deploys, DNS edits, running destructive migrations, deleting resources or rotating live secrets.
5. Run quality checks before building; deploy to staging for smoke tests, then promote with a documented rollback mechanism.
6. Use CI secret stores and short-lived identities when available. Never hard-code registry credentials or commit `.env` files.
7. Ensure logs, uptime/health probes and a rollback owner are identified; verify configuration on the target, not just local builds.
8. The `scripts/check.sh` and `scripts/deploy.sh` examples are starting points only; inspect and adapt them to the stack and hosting platform before execution.
**Done when:** repeatable deployment, health verification and rollback are documented.
