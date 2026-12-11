# AI UI Design Tells & Fixes

Reference catalog for auditing generated HTML, CSS, React, Vue, or Svelte interfaces.

| Category | AI Slop Tell | Concrete Fix |
| :--- | :--- | :--- |
| **Palette** | Purple-to-cyan / indigo-to-pink gradient text on hero H1 | High-contrast solid ink on neutral surface; reserve accent for primary action or key marker |
| **Dark Mode** | `#0f172a` slate background + glowing neon blur blobs behind cards | Intentional warm charcoal or deep neutral `#111214` with crisp `1px` borders (`rgba(255,255,255,0.09)`) |
| **Surfaces** | `backdrop-blur` glassmorphism on standard content cards | Solid or subtly stepped surfaces (`#ffffff` on `#f7f6f2`) separated by `1px` hairlines |
| **Hero Pattern** | Centered `✨ Introducing v2.0` pill + H1 + 2 buttons + 3 icon cards | Left-aligned editorial hero, split product/spec preview, or direct interactive workspace |
| **Typography** | Unstyled Inter everywhere, loose hero tracking, proportional digits in tables | Pair expressive display + clean body or mono; `-0.03em` H1 tracking; `font-variant-numeric: tabular-nums` |
| **Cards** | Every item boxed in a rounded-2xl card with `shadow-lg` and `hover:scale-105` | Use hairline-divided rows, clean grids, or subtle background shift on hover (`150ms`) |
| **Iconography** | Lucide/Heroicons wrapped in pastel circular badges; emojis (`🚀`, `✨`, `💡`) in headers | Consistent stroke SVG icons sized to text, or plain typographic numerals (`01`, `02`) |
| **Copy & Data** | "Elevate your workflow", "Acme Corp", "Sarah Chen", `99.99% uptime`, `10x faster` | Specific product claims, realistic company/user names, authentic units and timestamps |
