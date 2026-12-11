# UI & Web Design Audit Checklist

Use this binary pass/fail check on any generated UI before shipping or accepting it.

1. **No default AI palette**: Zero purple/indigo-to-cyan gradients, zero neon glow box-shadows, and zero unmotivated glassmorphism.
2. **Restrained accent**: One primary accent color used functionally (actions, active states, focus)—not scattered across every heading and icon.
3. **Intentional typography**: Fonts fit the domain (not unstyled Inter), display headings have tight tracking (`-0.02em`+), and body text stays within `60–75ch`.
4. **Tabular numbers**: All numbers in tables, KPIs, pricing, and counters use `tabular-nums`.
5. **No template hero**: Hero avoids the centered `✨ pill badge -> gradient headline -> 2-button stack -> 3 icon cards` formula.
6. **Card restraint**: Related items use lists, hairline dividers, or grid alignment where full bordered cards add unnecessary visual noise.
7. **Zero emoji chrome**: No emojis used as UI icons, nav markers, or feature bullets.
8. **Accurate iconography**: No sparkle icons on non-AI features; consistent stroke width across all icons.
9. **Calm hover states**: Static cards do not scale/bounce (`scale-105`) on hover; motion stays within `150–200ms`.
10. **Clean separation**: Surfaces separate via tonal contrast or 1px borders rather than heavy drop shadows.
11. **Authentic copy**: Zero "Elevate your workflow", "Seamless integration", "Next-gen", or "Unlock the power" strings.
12. **Believable data**: Zero "Acme Corp", "TechFlow", "John Doe", "Sarah Chen", or uniform placeholder percentages (`99.9%`, `10x`, `500+`).
13. **Interactive states present**: Focus-visible rings, disabled states, empty states, and error states are styled and legible.
14. **Contrast & accessibility**: Text meets WCAG AA contrast (`>= 4.5:1` body, `>= 3:1` large text/UI), and interactive targets are at least `40–44px` on touch.
15. **Responsive integrity**: Zero horizontal scroll or clipped text at `375px` and `1280px`.
