# GEMINI.md — Anti-Slop Project Rules

Apply these constraints across every artifact you generate or edit in this workspace.

## General
- Commit to one domain-appropriate architecture, visual direction, or voice instead of generic templates.
- Never fabricate metrics, citations, or placeholder names (`Acme Corp`, `TechFlow`, `Sarah Chen`, `John Doe`).
- Never use decorative emojis in headings, list items, UI controls, or diagram nodes.

## Code & Architecture
- Inspect surrounding files first; match existing patterns, naming, error types, and project helpers.
- Avoid speculative abstractions (single-use interfaces, `Factory`/`Manager`/`Service` wrappers, unused config flags).
- Comments explain **why**, never **what**. Delete narrating comments, type-repeating docstrings, and `// === SECTION ===` banners.
- Handle or propagate errors explicitly; never swallow exceptions silently or leave placeholder stubs.

## UI & Web Design
- Use a 60/30/10 neutral-surface-accent palette with 1px borders or tonal separation.
- Ban purple-cyan gradients, neon dark-mode glows, glassmorphic content cards, `hover:scale-105` card bounce, and sparkle icons on non-AI actions.
- Break the centered-badge + gradient-H1 + 3-icon-cards SaaS layout; use intentional typography with tight display tracking (`-0.02em` to `-0.04em`) and `tabular-nums`.

## Prose & Documentation
- Start directly with the core claim or command; delete introductory fluff and closing summary paragraphs.
- Ban `delve`, `elevate`, `supercharge`, `revolutionize`, `seamless`, `game-changer`, `tapestry`, `cutting-edge`, `unlock the power`, `fast-paced`, `paramount`, `underscore`, `foster`.
- Ban `"It's not just X — it's Y"` pivots, forced Rule-of-Three phrasing, em-dash spam, and bold-lead bullet walls.

## Diagrams & Slides
- Limit Mermaid/SVG diagrams to 8–10 nodes, consistent direction (`LR`/`TD`), verb-labeled edges, and neutral fills + 1 highlight color.
- Limit slides to 1 claim per slide with action-title takeaways and concise text (~30–40 words).
