# Example: Architecture Diagram (Visuals)

Task: *Draw a Mermaid diagram showing how webhook events are ingested, verified, and processed asynchronously.*

## Before (AI Slop)

```mermaid
flowchart TD
    A["🌐 External Partner"] --> B["🚀 API Gateway"]
    B --> C["🔐 Auth & Rate Limiter"]
    C --> D["✨ Webhook Receiver"]
    D --> E["📝 Schema Validator"]
    E --> F["💾 Raw Event Logger"]
    E --> G["📨 Message Queue"]
    G --> H["⚙️ Worker Pool"]
    H --> I["🗄️ Primary DB"]
    H --> J["📊 Analytics Warehouse"]
    H --> K["🔔 Slack Notifier"]
    K --> L["👥 Ops Team"]

    style A fill:#fde68a,stroke:#d97706
    style B fill:#bfdbfe,stroke:#2563eb
    style C fill:#fecaca,stroke:#dc2626
    style D fill:#e9d5ff,stroke:#9333ea
    style E fill:#bbf7d0,stroke:#16a34a
    style G fill:#fed7aa,stroke:#ea580c
    style H fill:#a5f3fc,stroke:#0891b2
    style I fill:#ddd6fe,stroke:#7c3aed
```

## After

```mermaid
flowchart LR
    Partner["Partner Webhook"] -->|POST /webhooks| Edge["Ingress API"]
    Edge -->|Verify HMAC-SHA256| Edge
    Edge -->|202 Accepted; enqueue| Queue["SQS Webhook Queue"]
    Edge -->|401 on bad signature| Reject["Reject & Log"]
    Queue -->|Poll batch of 10| Worker["Event Worker"]
    Worker -->|Idempotent upsert| DB["Postgres events"]
    Worker -->|After 3 failures| DLQ["Dead-Letter Queue"]

    classDef neutral fill:#f8fafc,stroke:#cbd5e1,color:#0f172a;
    classDef focus fill:#eff6ff,stroke:#1d4ed8,color:#1e3a8a;
    class Partner,Edge,Reject,DB,DLQ neutral;
    class Queue,Worker focus;
```

## What Changed and Why

1. **Cut from 12 noisy nodes to 7 focused nodes**: Removed secondary side-effects (Analytics Warehouse, Slack, Ops Team) that diluted the ingestion path.
2. **Removed emojis and rainbow fills**: Replaced 8 competing pastel/saturated node colors with one neutral node style and one highlight color (`focus`) on the async queue/worker path.
3. **Replaced bare arrows with verb/protocol labels**: Every connector now states what crosses the wire (`POST /webhooks`, `202 Accepted; enqueue`, `Poll batch of 10`, `Idempotent upsert`, `After 3 failures`).
4. **Switched to `LR` flow**: Ingestion pipelines read naturally left-to-right, reducing vertical sprawl.
