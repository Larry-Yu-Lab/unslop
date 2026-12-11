---
name: unslop-ui
description: >-
  Designs and audits web interfaces, landing pages, and UI components without
  generic AI SaaS clichés (purple-cyan gradients, neon dark mode, glassmorphism,
  cookie-cutter 3-card heroes). Use when building or reviewing frontend UI, HTML/CSS,
  or design systems.
---

# Unslop UI

Build deliberate, domain-authentic interfaces instead of default SaaS templates. For a catalog of specific AI visual tells and replacements, read [design-tells.md](./references/design-tells.md).

## Workflow

1. **Lock visual direction first**:
   - Choose one concrete aesthetic anchor suited to the domain (editorial print, dense technical console, tactile light workspace, Swiss grid).
   - Define a 60/30/10 palette: 60% neutral canvas, 30% secondary surfaces separated by 1px hairline borders or subtle tonal steps, 10% single functional accent.
   - Pick intentional typography (avoid default Inter everywhere) with tight display tracking (`-0.02em` to `-0.04em`), `60–75ch` body measure, and `tabular-nums` for numeric data.
2. **Choose layout structure deliberately**:
   - Avoid the centered `✨ pill badge -> gradient headline -> 2 CTA buttons -> 3 equal icon-circle cards` template.
   - Use asymmetry, varied section density, hairline-divided lists, and open whitespace instead of wrapping every element in an identical card.
3. **Implement disciplined components and states**:
   - Keep hover transitions crisp (`150–200ms` ease-out); avoid `hover:scale-105` card bounce.
   - Reserve badges/pills for live status and counts. Never use emojis as UI icons, and never use sparkle icons unless the action invokes AI generation.
   - Style focus-visible rings, disabled states, empty states, and error states.
   - Populate every preview with realistic domain data (never "Acme Corp", "TechFlow", "Sarah Chen", or "99.9%").
4. **Verify before finishing**:
   - Check WCAG AA contrast (`>= 4.5:1` body, `>= 3:1` large text/controls).
   - Confirm responsive integrity at mobile (`375px`) and desktop (`1280px`) with zero horizontal overflow.
   - Inspect against [design-tells.md](./references/design-tells.md) and fix any remaining template clichés.
