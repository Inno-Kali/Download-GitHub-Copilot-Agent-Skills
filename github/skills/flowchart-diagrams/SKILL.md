---
name: flowchart-diagrams
description: Produce architecture diagrams, user journeys, API sequence diagrams, database ERDs and operational flowcharts, preferably as Mermaid source. Use for requests for diagrams or system visualisation.
---

# Flowchart and architecture diagrams
1. Choose the diagram matching the question: flowchart for decisions, sequence for request interactions, ERD for data relationships, and state diagram for lifecycle.
2. Inspect actual code and contracts first. Clearly distinguish observed architecture from proposed design.
3. Use concise Mermaid node labels; keep each diagram focused and avoid crossing multiple abstraction layers.
4. Include success, rejection, retry/timeout and human approval branches when relevant.
5. Put the diagram source under `docs/diagrams/*.md` or the repository's existing diagram convention.
6. Verify Mermaid syntax in the available renderer or tool; if unavailable, perform a manual syntax review and say so.
7. Explain assumptions and identify owners, boundaries, queues and persistent stores rather than drawing unsupported infrastructure.
Example decision flow:
```mermaid
flowchart TD
  A[Receive request] --> B{Validated?}
  B -- No --> C[Return validation error]
  B -- Yes --> D[Authorise request]
  D --> E{Allowed?}
  E -- No --> F[Return forbidden]
  E -- Yes --> G[Execute operation]
  G --> H[Respond and record metrics]
```
**Done when:** a developer can trace the full path and major failure branches unambiguously.
