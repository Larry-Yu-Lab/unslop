# IDE Rule Files

Drop-in instruction files tailored for AI coding editors and CLI agents. Keep rule files concise so they leave room for codebase context.

## Destination Paths

| Tool | Project-Level Destination | Global Destination | Source File |
| :--- | :--- | :--- | :--- |
| **Antigravity** | `AGENTS.md` or `GEMINI.md` | `~/.gemini/GEMINI.md` | [AGENTS.md](./AGENTS.md) / [GEMINI.md](./GEMINI.md) |
| **Claude Code** | `CLAUDE.md` | `~/.claude/CLAUDE.md` | [CLAUDE.md](./CLAUDE.md) |
| **OpenAI Codex** | `AGENTS.md` | `~/.codex/AGENTS.md` | [AGENTS.md](./AGENTS.md) |
| **Cursor** | `.cursor/rules/*.mdc` | — | [cursor/](./cursor/) |
| **GitHub Copilot** | `.github/copilot-instructions.md` | — | [copilot-instructions.md](./copilot-instructions.md) |

## Scoped Cursor Rules

`ide-rules/cursor/` splits rules by file type using Cursor's `.mdc` frontmatter so UI, prose, code, and diagram rules only load when editing matching files:

- `unslop-master.mdc` (`alwaysApply: true`) — core cross-domain constraints
- `unslop-ui.mdc` (`**/*.{tsx,jsx,vue,svelte,css,scss,html}`)
- `unslop-writing.mdc` (`**/*.{md,mdx,txt}`)
- `unslop-code.mdc` (`**/*.{ts,tsx,js,jsx,py,go,rs,java,rb,swift,kt}`)
- `unslop-visuals.mdc` (`**/*.{mmd,mermaid,svg}`)

## Installing with `install.sh`

Instead of copying manually, run:

```bash
../scripts/install.sh --target /path/to/your-repo --rules cursor
```
