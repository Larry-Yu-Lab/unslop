# CLAUDE.md — Anti-Slop Project Guidelines

Keep all generated code, UI, prose, and diagrams direct, idiomatic, and free of generic LLM defaults.

## Core Rules
- **No filler or synthetic claims**: State limits and trade-offs plainly. Never invent fake metrics, testimonials, or placeholder names (`Acme`, `TechFlow`, `Sarah Chen`, `John Doe`).
- **No decorative emojis**: Do not put emojis in headings, bullet lists, UI icons, or diagram labels.

## Code & Architecture
- Read neighboring files first and match existing naming, structure, error handling, and helpers.
- Prefer direct functions and plain structs over single-use `Factory`/`Manager`/`Service` abstractions.
- Write comments only to explain **why** (invariants, protocol quirks, deliberate trade-offs)—delete comments that narrate what the code visibly does.
- Omit JSDoc/docstrings that merely restate parameter and return types already visible in the signature.
- Never leave empty `catch` blocks, `catch { return null; }`, unused imports, or placeholder `// TODO` stubs.

## UI & Frontend
- Commit to one domain-appropriate visual direction using a 60/30/10 neutral-surface-accent palette and 1px hairline borders.
- Never use purple-to-cyan gradient headlines, neon dark-mode glow blobs, glassmorphism cards, `hover:scale-105` card bounce, or sparkle icons on non-AI features.
- Do not repeat the centered `badge + gradient headline + 3 icon-circle cards` SaaS template.
- Pair intentional fonts (avoid unstyled Inter everywhere), apply tight display tracking (`-0.02em` to `-0.04em`), and set `font-variant-numeric: tabular-nums` on numbers.

## Documentation & Copy
- Lead with the answer or exact command; cut warm-up openers and wrap-up conclusions.
- Never use: `delve`, `elevate`, `supercharge`, `revolutionize`, `seamless`, `game-changer`, `tapestry`, `cutting-edge`, `unlock the power`, `fast-paced`, `paramount`, `underscore`, `foster`.
- Avoid `"It's not just X — it's Y"` pivots, forced Rule-of-Three lists, em-dash spam (max 1 per paragraph), and walls of bold-lead bullets.

## Diagrams & Slides
- Keep Mermaid/SVG diagrams to 8–10 nodes, one direction (`LR` or `TD`), verb-labeled edges, and neutral fills + 1 accent color.
- Keep slides to 1 claim each with takeaway headlines and ~30–40 words max.
