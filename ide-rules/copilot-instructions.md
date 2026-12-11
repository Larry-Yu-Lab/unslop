# Copilot Instructions — Anti-Slop Standards

Follow these rules for all code, UI components, documentation, and diagrams in this repository.

## Code Quality
- Match existing project conventions, file structure, error handling, and dependencies before introducing new code.
- Write direct functions and minimal types; avoid single-use interfaces, `Factory`/`Manager`/`Service` wrappers, and speculative options.
- Add comments only to explain **why** (invariants, edge cases, external API quirks)—never write comments that describe what the next line does.
- Do not write JSDoc or docstrings that merely restate parameter and return types already present in the signature.
- Do not swallow errors in empty `catch` blocks or `catch { return null; }`. Never leave `// TODO` stub logic.

## UI & Frontend
- Use a 60/30/10 neutral-surface-accent color system with 1px borders rather than heavy shadows.
- Avoid purple-to-cyan gradients, neon dark-mode glows, glassmorphism on standard cards, `hover:scale-105` card zoom, and decorative emoji icons.
- Avoid cookie-cutter centered-hero + 3-icon-card templates; use intentional typography (`tabular-nums` for numeric data, tight tracking on display headings) and realistic domain data (never `Acme`, `TechFlow`, or `Sarah Chen`).

## Documentation & Copy
- Write concrete, direct prose without throat-clearing openers or summary conclusions.
- Avoid LLM buzzwords (`delve`, `elevate`, `supercharge`, `seamless`, `game-changer`, `tapestry`, `cutting-edge`, `unlock`, `paramount`, `underscore`, `foster`), `"not just X — it's Y"` pivots, and decorative emoji bullets.

## Diagrams
- Keep Mermaid/SVG diagrams under 10 nodes with one flow direction (`LR` or `TD`), verb-labeled edges, and neutral fills with at most one highlight color.
