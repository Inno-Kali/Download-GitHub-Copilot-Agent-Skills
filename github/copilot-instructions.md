# Repository-wide guidance for GitHub Copilot

- First inspect the existing repository and explain the actual stack, constraints and architecture before changes.
- Preserve established conventions. Prefer the smallest maintainable solution over introducing unnecessary frameworks or services.
- For full-stack changes, map UI -> API -> service -> database -> external integrations -> deployment, and update contracts and tests together.
- Apply relevant task-specific skills from `.github/skills/` (frontend, backend, responsiveness, APIs, Webflow, diagrams, workflows, databases, deployment and quality).
- Every feature should consider authentication, authorisation, validation, accessibility, slow networks, errors, performance and observability.
- Never commit secrets, invent API contracts, or make unapproved production/destructive changes.
- For a substantial task: provide a brief plan, implement, test, and summarise changed files, evidence and remaining risks.
- When instructions conflict with verified project requirements or security obligations, explain the trade-off and choose the safer path.
