# AI Code Smells Reference

Quick-reference patterns to remove during implementation or code review.

1. **Line-by-line narration**: `// Increment counter` right above `count += 1;` -> delete the comment.
2. **Redundant type docstrings**: `@param id - The string ID` on `(id: string)` -> omit parameter restatements; document only non-obvious behavior or constraints.
3. **Single-use interfaces & factories**: `IUserFetcher` + `UserFetcherImpl` + `UserFetcherFactory` used once -> export a plain `fetchUser()` function.
4. **Silent error swallowing**: `catch (e) { return null; }` -> propagate errors, return a typed `Result`, or log context and rethrow.
5. **Defensive checks inside strongly-typed internals**: `if (!Array.isArray(items))` on an internal `items: Item[]` parameter -> validate once at the external boundary.
6. **Speculative config bloat**: 8-option config structs where every caller uses defaults -> accept only the parameters needed now.
7. **Section banner comments**: `// ---------------- UTILS ----------------` -> use clean spacing or split cohesive files.
8. **Pure-code try/catch**: Wrapping deterministic array mapping or string formatting in `try/catch` -> remove the dead handler.
9. **Stub theater**: `// In a real app, query Postgres here` + hardcoded mock array -> implement the real path or raise an explicit unimplemented error if out of scope.
10. **Scope creep refactors**: Reformatting untouched functions or renaming unrelated variables in the same PR -> revert unrelated hunks.
