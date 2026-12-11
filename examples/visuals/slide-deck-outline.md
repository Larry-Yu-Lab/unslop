# Example: Slide Deck Outline (Visuals)

Task: *Outline a 5-slide engineering review deck explaining why checkout p99 latency regressed and how to fix it.*

## Before (AI Slop)

```markdown
### Slide 1: 🚀 Checkout Performance Overview
- **Mission-Critical Flow:** Checkout is the heart of our revenue engine.
- **Current Challenges:** Latency has increased over recent sprints.
- **Customer Impact:** Slow checkouts negatively affect user satisfaction.
- **Strategic Imperative:** Optimizing performance is paramount for Q1.
- **Agenda:** Metrics, Root Causes, Solutions, and Next Steps.

### Slide 2: 📊 Latency Metrics & Trends
- **P50 Performance:** Median latency remains relatively stable.
- **P95 Performance:** Elevated response times during peak traffic.
- **P99 Performance:** Significant spikes observed in production.
- **Error Rates:** Occasional timeouts reported by mobile clients.
- **Regional Variance:** EU and US clusters show different patterns.

### Slide 3: 🔍 Root Cause Analysis
- **Database Queries:** Unoptimized queries causing lock contention.
- **Third-Party APIs:** External tax service introducing delays.
- **Payload Size:** Large JSON payloads increasing serialization time.
- **Caching Strategy:** Underutilized Redis cache for catalog lookups.
- **Concurrency Limits:** Thread pool saturation under heavy load.

### Slide 4: 💡 Proposed Solutions
- **Database Indexing:** Add composite indexes to speed up lookups.
- **Async Processing:** Decouple non-critical tasks into background jobs.
- **Enhanced Caching:** Leverage Redis for frequently accessed SKUs.
- **Circuit Breakers:** Protect against third-party tax service stalls.
- **Observability:** Instrument comprehensive distributed tracing.

### Slide 5: 🎯 Roadmap & Next Steps
- **Phase 1 (Quick Wins):** Deploy indexes and cache updates.
- **Phase 2 (Architecture):** Implement async event-driven workflows.
- **Phase 3 (Validation):** Conduct load testing and monitor KPIs.
- **Expected Outcome:** Achieve 10x faster, seamless checkout experiences!
```

## After

```markdown
### Slide 1: Checkout p99 latency doubled to 1.84s after Nov 14 tax-API change
- **Visual**: Single line chart of checkout p99 latency (ms), Nov 1–Dec 1, with baseline `910 ms` muted in gray and post-Nov-14 spike highlighted in accent blue.
- **Takeaway callout**: Median (p50) stayed flat at `210 ms`; regression is isolated to tail calls.
- *Speaker notes*: State upfront that 1.84s exceeds our 1.0s SLA and triggers mobile client timeouts during promo windows.

### Slide 2: 74% of p99 tail time comes from synchronous tax-rate retries
- **Visual**: Horizontal waterfall breakdown of a slow `POST /checkout` trace (`1,840 ms` total: `1,360 ms` tax client retries, `290 ms` Postgres row locks, `190 ms` app/auth).
- *Speaker notes*: Explain that the Nov 14 client update changed retry backoff from 1 attempt to 3 exponential retries on HTTP 429.

### Slide 3: Postgres lock waits add 290 ms during inventory reservation
- **Visual**: Two-column query plan diff comparing current `SELECT ... FOR UPDATE` scan against indexed `sku_id + warehouse_id` lookup.
- *Speaker notes*: Secondary bottleneck only visible under concurrent flash-sale carts.

### Slide 4: Two changes cut simulated p99 from 1.84s back to 620 ms
- **Visual**: Compact 2-row action table:
  1. Cap tax-API timeout at `350 ms` + fallback to cached state-level rate table (Owner: Payments, Ship: Dec 15)
  2. Add composite index `(sku_id, warehouse_id)` on `inventory_holds` (Owner: Core DB, Ship: Dec 16)
- *Speaker notes*: Defer async event-bus refactor—it is unnecessary to meet the 1.0s SLA this quarter.

### Slide 5: Verification gate: 2x peak load test before Dec 18 promo
- **Visual**: 3-step timeline (`Dec 15` Staging canary -> `Dec 17` 2x load test @ 400 RPS -> `Dec 18` Freeze).
- **Success criterion**: Checkout p99 <= `750 ms` with zero 504 timeouts across 30-minute soak.
```

## What Changed and Why

1. **Replaced topic labels with action titles**: Every slide title now states the finding (`"Checkout p99 latency doubled to 1.84s..."`, `"74% of p99 tail time comes from..."`) instead of generic labels (`"Latency Metrics"`, `"Root Cause Analysis"`).
2. **Killed the 5-bullet-per-slide clone template**: Varied visual structure across all 5 slides (time-series chart -> trace waterfall -> SQL diff -> 2-row action table -> milestone timeline).
3. **Cut word count and moved prose to speaker notes**: On-slide text is scannable in 5 seconds, with real numbers (`1.84s`, `210 ms`, `74%`, `400 RPS`) instead of `"10x faster, seamless checkout"`.
4. **Scoped the recommendation honestly**: Explicitly deferred unnecessary architecture rewrites instead of listing five vague improvements.
