# unslop

Prompts, portable agent skills, and IDE rule files that strip generic AI defaults from interfaces, prose, code, and visuals. Every rule targets a concrete, observable tell—default purple-cyan gradients, buzzword-padded prose, over-abstracted boilerplate, rainbow diagrams—and replaces it with an explicit constraint.

## Quick Start

| Goal | What to grab | Where it goes |
| :--- | :--- | :--- |
| One prompt covering everything | [prompts/master.md](./prompts/master.md) | Paste into system prompt or chat |
| Short prompt for Custom Instructions (< 1,500 chars) | [prompts/master-compact.md](./prompts/master-compact.md) | ChatGPT Custom Instructions, Claude Preferences, Gemini Saved Info |
| Single-domain deep prompt | [prompts/](./prompts/) | Copy the domain `prompt.md` into your session |
| Agent Skills (Antigravity, Claude Code, Codex) | [skills/](./skills/) | `.agents/skills/` or `.claude/skills/` |
| Drop-in IDE rules | [ide-rules/](./ide-rules/) | Project root or `.cursor/rules/` |
| Automated install into a repo | [scripts/install.sh](./scripts/install.sh) | Run `./scripts/install.sh --help` |

## What It Covers

1. **UI & Web Design** ([prompts/ui-design/prompt.md](./prompts/ui-design/prompt.md), [skills/unslop-ui/SKILL.md](./skills/unslop-ui/SKILL.md))
   Breaks the default SaaS template (centered gradient badge, Inter + purple-to-cyan headline, 3 icon-in-circle cards, neon dark mode, fake testimonials) using disciplined color ratios, intentional typography, asymmetric layouts, and realistic domain data.

2. **Writing & Copy** ([prompts/writing/prompt.md](./prompts/writing/prompt.md), [skills/unslop-writing/SKILL.md](./skills/unslop-writing/SKILL.md))
   Strips AI lexicon (`delve`, `elevate`, `seamless`, `tapestry`), rhetorical crutches (`It's not just X — it's Y`, forced Rule-of-Three lists, em-dash spam), and bold-lead bullet walls in favor of concrete nouns, varied sentence lengths, and direct claims.

3. **Code & Architecture** ([prompts/code/prompt.md](./prompts/code/prompt.md), [skills/unslop-code/SKILL.md](./skills/unslop-code/SKILL.md))
   Prevents single-use wrapper classes, comments that narrate the next line, JSDoc restating TypeScript types, silent `catch` blocks, and placeholder stubs while respecting existing project conventions.

4. **Slides, Diagrams & Visuals** ([prompts/visuals/prompt.md](./prompts/visuals/prompt.md), [skills/unslop-visuals/SKILL.md](./skills/unslop-visuals/SKILL.md))
   Enforces one claim per slide with takeaway titles, Mermaid/SVG node budgets (max 8-10 nodes per diagram) with verb-labeled edges and muted palettes, and charts with direct data labels instead of legend clutter.

## Repository Map

```text
unslop/
├── prompts/                 # Copy-paste system prompts, compact instructions, and checklists
│   ├── master.md            # Full cross-domain prompt
│   ├── master-compact.md    # <1,500-char prompt for Custom Instructions boxes
│   ├── ui-design/           # prompt.md + checklist.md
│   ├── writing/             # prompt.md + banned-words.md
│   ├── code/                # prompt.md + smells.md
│   └── visuals/             # prompt.md + checklist.md
├── skills/                  # Portable SKILL.md packs with progressive-disclosure references
│   ├── unslop-all/
│   ├── unslop-ui/
│   ├── unslop-writing/
│   ├── unslop-code/
│   └── unslop-visuals/
├── ide-rules/               # Drop-in rule files for major AI coding tools
│   ├── AGENTS.md
│   ├── CLAUDE.md
│   ├── GEMINI.md
│   ├── copilot-instructions.md
│   └── cursor/              # Scoped .mdc rules
├── examples/                # Side-by-side "AI Slop vs. Human-Crafted" comparisons
└── scripts/
    └── install.sh           # Copies skills and rules into a target repository
```

## Before and After

Each example in [examples/](./examples/README.md) shows default LLM output alongside a revised version and breaks down the structural fixes:

- **UI**: [Landing page hero](./examples/ui-design/landing-hero.md) — replacing a neon glassmorphic SaaS template with an editorial, type-led layout.
- **Writing**: [README intro](./examples/writing/readme-intro.md) and [Product copy](./examples/writing/product-copy.md) — cutting emoji banners and hype copy down to concrete utility.
- **Code**: [API client](./examples/code/api-client.md) — collapsing a 90-line factory-wrapped fetch abstraction into a 35-line typed module.
- **Visuals**: [Architecture diagram](./examples/visuals/architecture-diagram.md) and [Slide deck outline](./examples/visuals/slide-deck-outline.md) — turning rainbow graphs and 6-bullet slides into scannable artifacts.

## Installing into Your Tools

### Copy-Paste (ChatGPT, Claude, Gemini)

1. Open [prompts/master-compact.md](./prompts/master-compact.md) for persistent profile preferences or Custom Instructions.
2. Open [prompts/master.md](./prompts/master.md) (or a single-domain `prompt.md`) when pasting into a Project, Gem, GPT, or conversation start.

### IDE Rules & Agent Skills

Copy files manually or run the installer from your target repository:

```bash
# Install all skills + Antigravity rules into your project
/path/to/unslop/scripts/install.sh --target . --skills all --rules antigravity

# Install Cursor .mdc rules + UI skill only
/path/to/unslop/scripts/install.sh --target . --skills ui --rules cursor
```

Manual destination paths by tool:

| Tool | Rule File Destination | Skills Destination |
| :--- | :--- | :--- |
| Antigravity | `AGENTS.md` or `GEMINI.md` | `.agents/skills/<skill-name>/` |
| Claude Code | `CLAUDE.md` | `.claude/skills/<skill-name>/` |
| Cursor | `.cursor/rules/*.mdc` | `.agents/skills/<skill-name>/` (if supported) |
| GitHub Copilot | `.github/copilot-instructions.md` | — |
| OpenAI Codex | `AGENTS.md` | `.agents/skills/<skill-name>/` |

See [ide-rules/README.md](./ide-rules/README.md) for global machine-wide paths and scoped rule details.

## Roadmap

- **v1 (Current)**: Complete prompt library, portable `SKILL.md` packs, IDE rule files, side-by-side examples, and installer script.
- **v2 (Planned)**: Interactive web showcase with live before/after UI previews, visual diff toggles, and one-click prompt/rule copying.

## License

[MIT](./LICENSE)
