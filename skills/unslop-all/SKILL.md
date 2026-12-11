---
name: unslop-all
description: >-
  Eliminates generic AI defaults ("AI slop") across UI/web design, prose, source
  code, and visuals (slides, diagrams, charts). Use when generating or reviewing
  mixed deliverables or when the user asks to remove AI-sounding patterns,
  generic templates, or ornamental bloat.
---

# Unslop All

Apply domain-specific constraints before generating output, then run a final pass to strip generic LLM defaults.

## Workflow

1. **Identify active domains** in the user's request (UI/web, writing, code, visuals) and commit to one clear aesthetic, voice, or architecture before drafting.
2. **Apply domain rules**:
   - **UI & Web Design**: Use a 60/30/10 neutral-surface-accent palette with 1px hairline borders. Pair domain-fit fonts (avoid unstyled Inter), apply tight display tracking (`-0.02em` to `-0.04em`), and use `tabular-nums` on data. Break the centered-hero + badge + 3-icon-card SaaS template. Ban purple-cyan gradients, neon glows, glassmorphism cards, `hover:scale-105`, emoji chrome, sparkle icons (unless literally AI), and fake names ("Acme", "TechFlow", "Sarah Chen").
   - **Writing & Copy**: Lead directly with the point. Use concrete nouns and active verbs. Ban `delve`, `elevate`, `supercharge`, `revolutionize`, `seamless`, `game-changer`, `tapestry`, `cutting-edge`, `unlock the power`, `fast-paced`, `paramount`, `underscore`, and `foster`. Ban `"It's not just X — it's Y"` pivots, forced Rule-of-Three lists, em-dash spam, bold-lead bullet walls, sycophantic openers, and summary endings.
   - **Code & Architecture**: Read neighboring files and match existing conventions first. Write direct code; avoid single-use factories/wrappers or speculative abstractions. Comments explain *why*, never *what*. Do not restate type signatures in docstrings, leave decorative comment banners, swallow errors silently, or ship placeholder stubs.
   - **Visuals (Slides, Diagrams, Charts)**: Enforce one claim per slide with an action title and ~30–40 words max; vary layouts. Cap Mermaid/SVG diagrams at 8–10 nodes with consistent flow (`LR`/`TD`), muted neutrals + 1 accent, verb-labeled edges, and no emojis. Label chart series directly with explicit units and mute baseline series.
3. **Pre-delivery audit**:
   - Scan output for decorative emojis, hype vocabulary, and `"not just X — it's Y"` pivots; delete or rewrite.
   - Check that every UI element, wrapper class, comment, and diagram node serves a concrete functional purpose.
   - Confirm all numbers, limitations, and trade-offs are grounded rather than invented.
