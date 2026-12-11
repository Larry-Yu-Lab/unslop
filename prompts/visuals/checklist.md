# Slides, Diagrams & Charts Audit Checklist

Run this binary check before finalizing any visual artifact.

## Slides
1. **Single takeaway**: Every slide makes exactly one clear claim.
2. **Action headlines**: Slide titles state conclusions, not generic section labels.
3. **Low text density**: On-slide text stays concise (~30–40 words max); narrative lives in speaker notes.
4. **Layout variety**: No two consecutive slides share the same 5-bullet or 3-box template.
5. **No emoji decoration**: Zero emojis used as bullet markers or section badges.

## Technical Diagrams (Mermaid / SVG)
6. **Readable scale**: 10 nodes or fewer per diagram (complex systems split across views).
7. **Clear direction**: Single dominant flow (`LR` or `TD`) with minimal edge crossings.
8. **Labeled edges**: Arrows specify protocols, payloads, or actions.
9. **Muted palette**: Neutral nodes + at most 1 accent color; no rainbow fills.
10. **Clean labels**: Short plain-text node names (no emojis or paragraph-length boxes).

## Data Charts
11. **Honest encoding**: Bar charts start at zero; no 3D effects or pie charts with >4 slices.
12. **Explicit units**: Axis or subtitle states exact units and time range.
13. **Direct labels**: Series/values labeled cleanly without crowded legends.
14. **Visual focus**: Baseline series muted in gray; only the primary insight uses accent color.
15. **Legible axes**: Horizontal labels, light or omitted gridlines, `tabular-nums` ticks.
