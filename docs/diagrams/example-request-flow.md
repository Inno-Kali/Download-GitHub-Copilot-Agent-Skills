# Request flow (illustrative, not inferred from your project)

```mermaid
sequenceDiagram
  actor User
  participant UI as Frontend
  participant API as Backend API
  participant DB as Database
  User->>UI: Submit form
  UI->>API: POST /resources
  API->>API: Validate and authorise
  alt invalid or forbidden
    API-->>UI: 4xx + safe error
  else accepted
    API->>DB: Transactional write
    DB-->>API: Result
    API-->>UI: 201 + resource
  end
  UI-->>User: Feedback
```

Replace actors, endpoint paths and response codes with those verified in your codebase.
