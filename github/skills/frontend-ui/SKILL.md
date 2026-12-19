---
name: frontend-ui
description: Build and improve production-quality frontend applications, component architecture, state, forms, performance and design systems. Use for UI and frontend tasks.
---

# Frontend UI engineering
1. Inspect the actual framework, package manager, routing, styling, design tokens and existing component conventions before making changes. Never impose React, Vue, or another framework without reason.
2. Translate requirements into routes, components, states and data contracts. Identify loading, empty, error, success and permission-denied states.
3. Use semantic HTML, keyboard-accessible controls, visible focus, accessible names, and meaningful form feedback.
4. Prefer reusable components with focused responsibilities; avoid speculative abstractions. Keep state near its owner and separate server state from presentation state.
5. Implement progressive enhancement, sensible code splitting and support for slow networks. Treat SEO and metadata as route-specific concerns.
6. Never embed private credentials or server-only secrets into a client bundle. Render untrusted content safely and do not bypass framework escaping.
7. Add or update relevant component and integration tests, then run the project's lint, type checks and build.
8. Report affected routes/components, screenshots or manual checks if available, tests run and any unverified browser behaviour.
**Done when:** common UI states work, accessibility and responsiveness are examined, and the project builds.
