# Contributing to unslop

Contributions are welcome: new observable AI tells, tighter prompts, better examples, and support for additional editors or agent runtimes.

## Standards for Every Contribution

1. **Name the observable tell and the exact fix.**
   Do not submit vague advice like "make the writing sound human" or "use better typography." Specify what the model outputs by default (for example, `hover:scale-105` on static cards, or `"It's not just X — it's Y"` pivots) and what to do instead.

2. **Before/after examples must change structure, not just synonyms.**
   If you add a comparison in `examples/`, the "After" version must fix the underlying structure, hierarchy, or substance—not merely swap out buzzwords while keeping the same template.

3. **Keep prompts and rules concise.**
   Every line in a system prompt or IDE rule file costs context window budget. Cut repetition, avoid filler prose, and keep examples short.

4. **Pass the repo's own rules.**
   All documentation, prompts, skills, and "After" examples must follow `prompts/master.md`:
   - No decorative emoji bullets or headings.
   - No AI hype vocabulary outside explicit banned-word tables and "Before" examples.
   - No rhetorical filler or synthetic praise.

## Adding Content

- **New tell or smell**: Add it to the appropriate checklist or reference file under `prompts/` or `skills/*/references/`, keeping both synchronized if applicable.
- **New before/after example**: Place it under `examples/<domain>/` with a `Before (AI Slop)`, `After`, and `What Changed and Why` section, and link it in `examples/README.md`.
- **New IDE rule target**: Add the template to `ide-rules/`, document its destination path in `ide-rules/README.md`, and update `scripts/install.sh` if appropriate.

## Verification Before Opening a PR

Run a quick check across your edits:
- Verify all relative Markdown links resolve to existing files.
- Verify any `SKILL.md` file has valid YAML frontmatter (`name` matching its directory name, and a clear third-person `description`).
- Verify any `.mdc` file has valid Cursor frontmatter (`description`, `globs`, `alwaysApply`).
- Test `scripts/install.sh` against a temporary directory if you modified installation paths.
