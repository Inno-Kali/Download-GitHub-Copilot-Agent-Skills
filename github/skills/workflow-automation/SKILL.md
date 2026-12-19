---
name: workflow-automation
description: Design application workflows, background jobs, queues, event handlers, business approvals and CI automations. Use for multi-step processes and orchestration.
---

# Workflow automation
1. Map trigger, actors, permissions, inputs, state transitions, outputs, timeouts and termination conditions.
2. Identify human approval gates and irreversible operations. Never auto-approve or bypass them.
3. Prefer explicit state machines for business process status. Record correlation IDs when tracing across services.
4. Make event handlers idempotent; assume at-least-once delivery unless guarantees are established. Define retry, dead-letter and recovery strategies.
5. Separate transactional changes from external side effects where possible; consider outbox patterns when reliable publication is required.
6. Schedule with timezone/DST awareness and define how missed or duplicate runs are handled.
7. Test retries, reentrancy, partial outage, cancellation and compensation. Avoid infinite retry loops.
8. Document an operator runbook including safe replay and escalation.
**Done when:** state transitions and recovery are testable and observable.
