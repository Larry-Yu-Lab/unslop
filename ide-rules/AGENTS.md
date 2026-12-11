# Project Anti-Slop Rules

Follow these constraints across code, UI, documentation, and diagrams.

## General
- Match existing repository conventions before introducing new patterns or dependencies.
- Never invent placeholder identities (`Acme`, `TechFlow`, `Sarah Chen`, `John Doe`), fake metrics, or stub implementations.
- Never use decorative emojis (`🚀`, `✨`, `🔥`, `💡`, `🎯`) in headings, bullets, UI chrome, or diagram nodes.

## Code
- Write direct, minimal implementations; do not add single-use `Factory`, `Manager`, `Provider`, or `Service` wrappers.
- Comments explain **why** (invariants, edge cases, external quirks), never **what** the next line does.
- Do not restate parameter/return types in JSDoc or docstrings. Ban decorative banner comments (`// === UTILS ===`).
- Never swallow exceptions in empty or `return null` `catch` blocks; propagate or handle them explicitly.
- Keep diffs tightly scoped; preserve unrelated existing comments and formatting.

## UI & Styling
- Use a restrained 60/30/10 neutral-surface-accent palette with 1px hairline borders instead of heavy shadows.
- Ban purple-to-cyan gradients, neon dark-mode glows, and glassmorphism on standard cards.
- Avoid the generic SaaS template (centered `✨` badge + gradient H1 + 3 icon-in-circle cards).
- Use tight display tracking (`-0.02em` to `-0.04em`), `tabular-nums` on numeric data, and crisp transitions (`150–200ms`); avoid `hover:scale-105` on static cards.

## Docs & Copy
- Start directly with the point; skip throat-clearing openers and hollow closing summaries.
- Ban `delve`, `elevate`, `supercharge`, `revolutionize`, `seamless`, `game-changer`, `tapestry`, `cutting-edge`, `unlock the power`, `fast-paced`, `paramount`, `underscore`, and `foster`.
- Ban `"It's not just X — it's Y"` pivots, forced Rule-of-Three lists, and repeated `**Bold:** explanation` bullet walls.

## Diagrams & Visuals
- Cap Mermaid/SVG diagrams at 8–10 nodes with one flow direction (`LR` or `TD`), verb-labeled edges, and neutral fills + at most 1 accent color.
- Slide outlines use one claim per slide with action-title takeaways (~30–40 words max per slide).
