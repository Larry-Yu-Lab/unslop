# Example: Release Notes & Product Copy (Writing & Copy)

Task: *Write release notes for v2.4 of a time-tracking desktop app adding offline queuing and CSV export fixes.*

## Before (AI Slop)

```markdown
## 🎉 What's New in Version 2.4!

We're thrilled to announce a transformative new update that elevates your time-tracking experience! In our relentless commitment to delivering a seamless, cutting-edge workflow, v2.4 introduces game-changing enhancements designed to empower your productivity.

### ✨ Highlights
- **🌐 Offline Resilience Reimagined:** Never lose track of your valuable time again! Our robust new offline engine effortlessly captures your entries even when connectivity falters, automatically syncing everything the moment you're back online.
- **📊 Next-Gen CSV Exports:** Moreover, we've meticulously refined our reporting pipeline to ensure crystal-clear, rock-solid exports across every platform.

In conclusion, by embracing v2.4, whether you're a solo freelancer or a fast-moving agency, you'll unlock smoother days and smarter insights. Update today!
```

## After

```markdown
## v2.4.0 (2026-12-10)

### Offline entry queue
Timer starts, stops, and manual edits now write to a local SQLite queue when your network drops. Once connectivity returns, queued entries sync in chronological order without overwriting entries modified on another device.

- **Conflict behavior**: If an entry was edited on two devices while offline, the newer timestamp wins and the previous version is saved under *Settings > Sync Conflicts*.
- **Limit**: Queues up to 10,000 offline events before requiring a sync.

### CSV export fixes
- Fixed UTF-8 BOM handling so accented client names open cleanly in Excel on Windows.
- Time durations now export as decimal hours (`1.75`) in the `Hours` column alongside `HH:MM:SS` in `Duration`, instead of mixing formats in one column.
```

## What Changed and Why

1. **Replaced filler celebration with verifiable behavior**: Cut `"thrilled to announce"`, `"transformative"`, `"relentless commitment"`, `"game-changing"`, and `"In conclusion, by embracing..."`.
2. **Specified edge cases and units**: Stated where offline entries live (SQLite), how conflicts resolve, the queue cap, and the exact CSV column change (`1.75` vs `HH:MM:SS`).
3. **Eliminated stacked hype adjectives and emoji headers**: Removed `🎉`, `✨`, `🌐`, `📊`, and generic praise.
