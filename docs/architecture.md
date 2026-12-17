# Architecture
{{What the system does in 3 sentences.}}

```mermaid
flowchart LR
  UI[ui] --> API[api]
  CLIENT[client] --> API
  API --> DB[(db)]
  W[worker] --> API
```
| Service | Responsibility |
|---|---|
| api | {{...}} |
| ui | {{...}} |
| client | {{...}} |
| worker | {{...}} |
