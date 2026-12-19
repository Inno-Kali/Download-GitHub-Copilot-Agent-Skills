---
name: webflow-integration
description: Work with the Webflow platform, CMS collections, forms, embeds and API-driven sync. Use for Webflow websites and Webflow-to-app integrations.
---

# Webflow integration
1. First clarify from context whether Webflow means the hosted Webflow platform or a generic website user journey. Do not conflate them.
2. Consult current official Webflow API and CMS documentation before choosing endpoints, auth scopes, field types or publication workflow.
3. Identify site, collection, item structure, locale support, staging/publication and ownership of the canonical source of content.
4. Design reversible field mappings and stable external identifiers for synchronisation. Plan deduplication, conflicts and deletions.
5. Keep API tokens server-side; where using custom code embeds, never expose privileged actions or secrets in page JavaScript.
6. Respect documented pagination, rate limits and webhook verification; test with a non-production site or collection where possible.
7. Prepare a sync rehearsal: create/update/no-op/delete cases, failed requests, retries and reconciliation report.
8. Document Webflow-side manual configuration (site IDs, fields, permissions and publishing steps) instead of pretending these are provisioned automatically.
**Done when:** mapping, publication behaviour, rollback and credential handling are explicit.
