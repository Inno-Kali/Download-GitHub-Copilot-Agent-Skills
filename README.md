# GitHub Copilot Full-Stack Agent Skills Pack

10 project agent skills plus repository-wide Copilot instructions, example CI and safe, adaptable scripts.

## Install
1. Extract the ZIP **at your repository root**, retaining the `.github/` folder.
2. Review `.github/copilot-instructions.md` and customise the guidance to your stack.
3. Commit `.github/skills/*/SKILL.md` so collaborators and Copilot can discover the skills.
4. Adapt example checks, CI and deployment scripts before running them. They do **not** deploy anything by default.
5. Ask Copilot to perform a relevant task, for example: "Build a mobile-friendly dashboard with a backend API and diagram the request flow." It can load relevant skills by task.

## Skills
- `frontend-ui`: components, routes, forms, frontend quality.
- `backend-services`: backend endpoints, access control, error handling.
- `responsive-accessibility`: layouts, keyboard and touch usability.
- `api-integrations`: third-party APIs and webhooks.
- `webflow-integration`: Webflow CMS/site integrations and publishing.
- `flowchart-diagrams`: Mermaid flowcharts, sequences and ERDs.
- `workflow-automation`: background jobs, queues and approvals.
- `database-integrations`: schema design, migrations and queries.
- `hosting-deployment`: hosting, CI/CD, release and rollback.
- `quality-security-testing`: testing, debugging and security review.

## Files
- `.github/copilot-instructions.md`: always-on guidance.
- `.github/skills/<skill>/SKILL.md`: individually discoverable skills.
- `examples/example-quality.yml`: sample Node.js CI; copy to `.github/workflows/quality.yml` after adapting.
- `scripts/check.sh`: local project checks; supports npm projects and documents unsupported stacks.
- `scripts/deploy.sh`: explicit pre-flight and Docker image build; no registry push or production deploy.
- `docs/diagrams/example-request-flow.md`: Mermaid example.

## Customise first
Set real package commands, API providers and credential names; choose your database, hosting target, Webflow scopes (if relevant), staging and rollback procedures. The pack is framework-agnostic, not a complete deployable application.

## References
- https://docs.github.com/copilot/how-tos/use-copilot-agents/coding-agent/create-skills
- https://docs.github.com/copilot/how-tos/copilot-on-github/customize-copilot/add-custom-instructions/add-repository-instructions
