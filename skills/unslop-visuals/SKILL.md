---
name: unslop-visuals
description: >-
  Designs and audits presentation slide decks, Mermaid/SVG architecture diagrams,
  and data charts for clarity and restraint. Use when creating decks, system
  diagrams, flowcharts, or analytical charts.
---

# Unslop Visuals

Create scannable slides, diagrams, and charts without template bloat or visual clutter. Read [visual-tells.md](./references/visual-tells.md) for specific failure modes and replacements.

## Workflow

1. **State the single takeaway first**:
   - For slides: write one sentence per slide stating the conclusion (this becomes the slide title).
   - For diagrams: define the exact scope (request flow, data pipeline, or component ownership—not all three at once).
   - For charts: state the comparison or trend the viewer should notice first.
2. **Enforce strict density and structure**:
   - **Slides**: ~30–40 words max per slide; move narrative detail to speaker notes; vary layouts across consecutive slides (no repeated 5-bullet or 3-box grids).
   - **Diagrams (Mermaid / SVG)**: cap at 8–10 nodes; use one flow direction (`LR` or `TD`); label every edge with a verb/protocol (`POST /events`, `reads`); use neutral node fills with at most one highlight color.
   - **Charts**: label series directly when feasible, state exact units and time ranges, mute baseline data in gray, and avoid 3D effects or multi-slice pie charts.
3. **Strip decorative clutter**:
   - Remove all emojis from slide titles, bullets, diagram nodes, and chart legends.
   - Remove rainbow per-node coloring and heavy drop shadows.
4. **Audit against [visual-tells.md](./references/visual-tells.md)** before delivering.
