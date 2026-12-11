---
name: unslop-code
description: >-
  Writes and reviews source code without AI over-engineering, narrating comments,
  single-use wrapper classes, or silent error swallowing. Use when implementing
  features, refactoring, or auditing AI-generated code.
---

# Unslop Code

Produce concise, idiomatic code that fits the host repository. See [code-tells.md](./references/code-tells.md) for concrete before/after smell patterns.

## Workflow

1. **Inspect local conventions first**:
   - Read neighboring modules before creating new files or abstractions.
   - Match existing naming, directory layout, error handling, and dependencies; reuse existing repo utilities.
2. **Keep architecture proportional**:
   - Write direct functions and plain data structures.
   - Do not introduce `Factory`, `Manager`, `Provider`, `Service`, or `Abstract` interfaces for a single implementation.
   - Do not extract tiny 2–3 line expressions into single-use helpers unless isolating non-trivial invariants.
3. **Enforce comment and docstring hygiene**:
   - Write comments only for **why** (invariants, protocol quirks, deliberate trade-offs)—never for **what** the code visibly does.
   - Omit docstrings/JSDoc that simply repeat parameter and return types already declared in the signature.
   - Never add decorative ASCII banners (`// ==== HELPERS ====`).
   - Preserve existing unrelated comments when modifying files.
4. **Verify real error handling and completeness**:
   - Never swallow errors in empty or `return null` `catch` blocks; propagate or handle with context.
   - Remove unused imports, dead variables, speculative config options, and `// TODO: implement` stubs.
5. **Run project checks**:
   - Run the repository's existing tests, typechecker, or linter after edits and report exact observed outcomes.
