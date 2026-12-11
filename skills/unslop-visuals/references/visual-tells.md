# Visuals & Diagrams AI Tells

Common AI visual defaults and their direct replacements.

## Slide Decks
- **Topic-label titles** (`"Market Opportunity"`, `"Architecture Overview"`) -> **Action titles** (`"Mid-market teams spend 6h/week on manual reconciliation"`).
- **Wall-of-bullets template** (5 bold-lead bullets on every slide) -> **Varied visual evidence** (1 metric callout, 2-column before/after, compact 3-row table, or diagram).
- **4-card pastel icon grid** -> Cut decorative icons; keep only the data or comparison that supports the claim.

## Mermaid & SVG Diagrams
- **20-node spaghetti graphs** -> Split into an 8-node overview + focused subsystem diagrams.
- **Rainbow node fills** (red, blue, green, purple, orange boxes with no legend) -> Neutral canvas fills + 1 accent color for the focal path or new component.
- **Unlabeled arrows** (`A --> B --> C`) -> Verb/protocol labels (`A -->|gRPC GetUser| B -->|SQL read| C`).
- **Emoji node text** (`A["🚀 API Gateway"]`) -> Plain names (`A["API Gateway"]`).

## Data Charts
- **Rainbow bar/line palettes** -> Neutral gray baselines + 1 accent color for the highlighted series.
- **Distant multi-item legends** -> Direct endpoint or bar labels where spacing allows.
- **Missing units / truncated bar baselines** -> Explicit units in subtitle (`"Latency (ms)"`), zero baseline on bar charts.
