# Example: Landing Page Hero (UI & Web Design)

Task: *Build a landing page hero for a database schema diff and migration tool called **SchemaDiff**.*

## Before (AI Slop)

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>SchemaDiff — Elevate Your Database Workflow</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-slate-950 text-white font-sans antialiased">
  <section class="relative overflow-hidden py-24 px-6 text-center">
    <!-- Glowing background blobs -->
    <div class="absolute -top-24 left-1/2 -translate-x-1/2 w-[600px] h-[300px] bg-purple-600/30 blur-3xl rounded-full"></div>

    <div class="relative max-w-4xl mx-auto">
      <span class="inline-flex items-center gap-2 px-4 py-1.5 rounded-full bg-white/10 border border-white/20 text-purple-300 text-sm mb-6 backdrop-blur">
        ✨ Introducing SchemaDiff 2.0
      </span>

      <h1 class="text-5xl md:text-6xl font-extrabold tracking-tight bg-gradient-to-r from-purple-400 via-pink-400 to-cyan-400 bg-clip-text text-transparent">
        Supercharge Your Database Migrations Effortlessly
      </h1>

      <p class="mt-6 text-lg text-slate-300 max-w-2xl mx-auto">
        It's not just a migration tool — it's a seamless, next-gen platform that empowers modern teams to unlock blazing-fast deployments with zero friction.
      </p>

      <div class="mt-8 flex justify-center gap-4">
        <a href="#start" class="px-6 py-3 rounded-xl bg-gradient-to-r from-purple-500 to-cyan-500 font-semibold shadow-lg shadow-purple-500/25">
          🚀 Get Started Free
        </a>
        <a href="#demo" class="px-6 py-3 rounded-xl bg-white/10 border border-white/20 font-semibold backdrop-blur">
          View Live Demo
        </a>
      </div>

      <div class="mt-16 grid grid-cols-1 md:grid-cols-3 gap-6 text-left">
        <div class="p-6 rounded-2xl bg-white/5 border border-white/10 backdrop-blur hover:scale-105 transition">
          <div class="w-10 h-10 rounded-full bg-purple-500/20 flex items-center justify-center mb-4">⚡</div>
          <h3 class="font-bold text-lg">Blazing Fast</h3>
          <p class="mt-2 text-sm text-slate-400">Experience 10x faster schema diffs in today's fast-paced engineering landscape.</p>
        </div>
        <div class="p-6 rounded-2xl bg-white/5 border border-white/10 backdrop-blur hover:scale-105 transition">
          <div class="w-10 h-10 rounded-full bg-cyan-500/20 flex items-center justify-center mb-4">🔒</div>
          <h3 class="font-bold text-lg">Enterprise Security</h3>
          <p class="mt-2 text-sm text-slate-400">Robust protection with 99.99% uptime trusted by TechFlow and Acme Corp.</p>
        </div>
        <div class="p-6 rounded-2xl bg-white/5 border border-white/10 backdrop-blur hover:scale-105 transition">
          <div class="w-10 h-10 rounded-full bg-pink-500/20 flex items-center justify-center mb-4">✨</div>
          <h3 class="font-bold text-lg">Seamless Workflow</h3>
          <p class="mt-2 text-sm text-slate-400">"SchemaDiff revolutionized our CI pipeline!" — Sarah Chen, VP of Engineering</p>
        </div>
      </div>
    </div>
  </section>
</body>
</html>
```

## After

```html
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>SchemaDiff — Postgres migration plans you can audit</title>
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Newsreader:opsz,wght@6..72,500&family=IBM+Plex+Mono:wght@400;500&family=Plus+Jakarta+Sans:wght@400;500;600&display=swap" />
  <style>
    :root {
      --bg: #f6f4ef;
      --surface: #ffffff;
      --ink: #161614;
      --muted: #5b5a54;
      --border: #ddd9ce;
      --accent: #1d4ed8;
    }
    * { box-sizing: border-box; }
    body {
      margin: 0;
      background: var(--bg);
      color: var(--ink);
      font-family: "Plus Jakarta Sans", system-ui, sans-serif;
      line-height: 1.55;
      -webkit-font-smoothing: antialiased;
    }
    .wrap { max-width: 1120px; margin: 0 auto; padding: 48px 24px 72px; }
    .topbar {
      display: flex; justify-content: space-between; align-items: center;
      padding-bottom: 20px; border-bottom: 1px solid var(--border);
      font-size: 14px;
    }
    .brand { font-weight: 600; letter-spacing: -0.02em; }
    .nav { display: flex; gap: 24px; color: var(--muted); }
    .nav a { color: inherit; text-decoration: none; }
    .hero {
      display: grid; grid-template-columns: 1.1fr 1fr; gap: 48px;
      align-items: start; padding-top: 56px;
    }
    h1 {
      margin: 0 0 18px;
      font-family: "Newsreader", Georgia, serif;
      font-weight: 500;
      font-size: clamp(2.25rem, 4.2vw, 3.35rem);
      line-height: 1.08;
      letter-spacing: -0.03em;
    }
    .lead { margin: 0 0 28px; max-width: 52ch; color: var(--muted); font-size: 1.05rem; }
    .actions { display: flex; align-items: center; gap: 16px; flex-wrap: wrap; }
    .btn {
      display: inline-block; padding: 11px 18px;
      background: var(--ink); color: var(--bg);
      text-decoration: none; font-size: 14px; font-weight: 500;
      border-radius: 6px; transition: background-color 160ms ease-out;
    }
    .btn:hover { background: var(--accent); }
    .cmd {
      font-family: "IBM Plex Mono", monospace; font-size: 13px;
      padding: 10px 14px; background: var(--surface);
      border: 1px solid var(--border); border-radius: 6px;
    }
    .specs {
      margin-top: 40px; border-top: 1px solid var(--border);
      display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; padding-top: 20px;
    }
    .specs dt { font-size: 12px; text-transform: uppercase; letter-spacing: 0.05em; color: var(--muted); }
    .specs dd { margin: 4px 0 0; font-size: 15px; font-weight: 500; font-variant-numeric: tabular-nums; }
    .diff-panel {
      background: var(--surface); border: 1px solid var(--border); border-radius: 8px;
      overflow: hidden; font-family: "IBM Plex Mono", monospace; font-size: 12.5px;
    }
    .diff-head {
      display: flex; justify-content: space-between; padding: 10px 14px;
      border-bottom: 1px solid var(--border); color: var(--muted);
    }
    .diff-body { padding: 16px; margin: 0; line-height: 1.6; overflow-x: auto; }
    .warn { color: #9a3412; background: #fff7ed; display: block; padding: 2px 6px; margin: 6px -6px; border-radius: 4px; }
    .add { color: #166534; }
    @media (max-width: 860px) { .hero { grid-template-columns: 1fr; } }
  </style>
</head>
<body>
  <div class="wrap">
    <header class="topbar">
      <span class="brand">SchemaDiff</span>
      <nav class="nav">
        <a href="#checks">Lock Checks</a>
        <a href="#cli">CLI Reference</a>
        <a href="#changelog">v1.8.2</a>
      </nav>
    </header>

    <main class="hero">
      <div>
        <h1>Catch table locks before a migration hits production.</h1>
        <p class="lead">
          SchemaDiff compares your branch DDL against live PostgreSQL catalog metadata and flags blocking ALTER TABLE locks, missing concurrent indexes, and destructive drops in CI.
        </p>
        <div class="actions">
          <a class="btn" href="#cli">Install CLI</a>
          <code class="cmd">brew install schemadiff/tap/schemadiff</code>
        </div>

        <dl class="specs">
          <div><dt>Supported</dt><dd>PostgreSQL 13–17</dd></div>
          <div><dt>Lock rules</dt><dd>28 static checks</dd></div>
          <div><dt>Runtime</dt><dd>Single 14 MB binary</dd></div>
        </dl>
      </div>

      <aside class="diff-panel" aria-label="Example lock analysis output">
        <div class="diff-head">
          <span>migrations/20261209_add_org_idx.sql</span>
          <span>1 blocking lock</span>
        </div>
        <pre class="diff-body"><span class="add">+ CREATE INDEX idx_invoices_org ON invoices (org_id);</span>
<span class="warn">! BLOCKING: Acquires SHARE lock on invoices (4.2M rows).
  Fix: Use CREATE INDEX CONCURRENTLY and disable tx wrapper.</span></pre>
      </aside>
    </main>
  </div>
</body>
</html>
```

## What Changed and Why

1. **Replaced generic dark-slate neon template with an editorial technical workspace**: Warm paper canvas (`#f6f4ef`), solid ink (`#161614`), hairline borders (`1px solid #ddd9ce`), and one functional accent (`#1d4ed8`).
2. **Removed template hero formula**: Replaced the centered `✨ Introducing` badge + gradient H1 + 3 bouncing glassmorphic icon cards with an asymmetric 2-column layout pairing a clear problem statement with an actual migration lock-check output.
3. **Replaced fake claims and placeholder identities**: Cut `"10x faster"`, `"99.99% uptime"`, `"Acme Corp"`, and `"Sarah Chen"`. Added concrete tool facts (PostgreSQL 13–17, 28 static checks, 14 MB binary, real `brew install` command).
4. **Fixed typography and restraint**: Paired `Newsreader` + `Plus Jakarta Sans` + `IBM Plex Mono`, set `-0.03em` display tracking, used `tabular-nums`, and removed all decorative emojis.
