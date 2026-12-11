# Example: Project README Intro (Writing & Copy)

Task: *Write the opening section of a README for **envcheck**, a CLI that validates `.env` files against a schema in CI.*

## Before (AI Slop)

```markdown
# 🚀 envcheck

**Supercharge your environment variable management!**

In today's fast-paced software development landscape, managing configuration across environments is paramount. Misconfigured secrets can silently derail deployments and undermine developer velocity.

It's not just a linter — it's a comprehensive, next-gen safeguard that empowers engineering teams to unlock seamless, zero-friction deployments with confidence.

## ✨ Key Features

- **⚡ Blazing-Fast Validation:** Effortlessly validate thousands of environment variables in milliseconds!
- **🔒 Rock-Solid Type Safety:** Robust schema enforcement ensures your production apps never fail unexpectedly.
- **🎯 Seamless CI/CD Integration:** Easily plugs into GitHub Actions, GitLab CI, and every modern pipeline!
- **💡 Developer-First Experience:** Meticulously crafted error messages highlight issues with crystal clarity.
```

## After

```markdown
# envcheck

Validates `.env` files and runtime environment variables against a typed schema in CI, failing the build before missing or malformed config reaches production.

## Install

```bash
npm install -D @acme-free/envcheck
```

Requires Node.js 20+.

## Usage

Create `env.schema.json` at your repo root:

```json
{
  "DATABASE_URL": { "type": "url", "required": true },
  "PORT": { "type": "integer", "default": 3000 },
  "STRIPE_WEBHOOK_SECRET": { "type": "string", "prefix": "whsec_" }
}
```

Run in CI or locally:

```bash
npx envcheck --file .env.production --schema env.schema.json
```

When validation fails, `envcheck` exits with code `1` and prints each missing or invalid key without echoing secret values.

## Limitations

- Validates syntax and types (`string`, `integer`, `boolean`, `url`, `prefix`), not live network reachability.
- Does not decrypt `.env.vault` or KMS-encrypted files; decrypt first in your CI step.
```

## What Changed and Why

1. **Deleted the throat-clearing opener and pivot cliché**: Cut `"In today's fast-paced..."` and `"It's not just a linter — it's..."` so the first sentence explains what the tool actually does.
2. **Removed emoji bullets and bold-lead hype wall**: Replaced the 4 generic feature bullets (`"Blazing-Fast"`, `"Rock-Solid"`, `"Seamless"`, `"Meticulously crafted"`) with an actual install command, schema snippet, CLI invocation, and exit behavior.
3. **Stated real boundaries**: Added explicit Node version requirement and two concrete limitations instead of claiming `"every modern pipeline"` works effortlessly.
