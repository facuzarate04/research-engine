---
name: re
description: Show research engine status, configured MCP servers, and available commands. Triggers on /re.
---

# RE Status Skill

Show research engine status and available commands.

## Trigger

`/re`

## Purpose

Display current research engine state, vault status (JSON data + rendered markdown), MCP server configuration, and help information.

## Process

### 1. Check Research Vault

Check vault structure and count files:

```bash
ls -la ~/Research-Vault/ 2>/dev/null
ls ~/Research-Vault/data/*.json 2>/dev/null | wc -l
ls ~/Research-Vault/{Research,Competitors,Gaps,Validation,Argentina}/*.md 2>/dev/null | wc -l
```

### 2. List Recent Research Data

Show the most recent JSON data files:

```bash
ls -t ~/Research-Vault/data/*.json 2>/dev/null | head -10
```

### 3. Check MCP Server Status

- **Brave Search**: Check if `BRAVE_API_KEY` environment variable is set
- **Playwright**: Check if `@playwright/mcp` is available
- **Built-in**: WebSearch and WebFetch are always available

### 4. Display Output

```markdown
## RE - Research Engine v2.0

### Architecture

```
Researchers (parallel) → JSON (vault/data/) → Analyst → JSON → Markdown (user)
```

### Vault Status

**Vault**: ~/Research-Vault/
**JSON data files**: X file(s)
**Rendered markdown**: Y file(s)
**Last research**: <date or "No research yet">

### Recent Research Data

| File | Type | Date | Confidence |
|------|------|------|------------|
| <filename>.json | research | YYYY-MM-DD | HIGH |

### MCP Servers

| Server | Status | Notes |
|--------|--------|-------|
| WebSearch/WebFetch | Active (built-in) | Always available |
| Brave Search | Active / Not configured | 2,000 free queries/month |
| Playwright | Active / Not configured | Browser automation |

### Researcher Profile

If `~/Research-Vault/context.json` exists, display:

**Profile**: <business_type> | <team> | <geography>
**Notes**: <notes or "None">

If not:

**Profile**: Not configured — run `/re:setup` or it will ask on first research

### Available Commands

| Command | Description |
|---------|-------------|
| `/re:setup` | Set up your researcher profile (3 questions) |
| `/re:research <industry>` | Find complaints, pain points, real user feedback |
| `/re:competitors <niche>` | Map competitors, pricing, weaknesses |
| `/re:gaps <market>` | Cross-reference complaints vs existing solutions |
| `/re:validate <idea>` | Check demand, alternatives, barriers |
| `/re:argentina <sector>` | Argentina-specific market analysis |
| `/re:export` | Render JSON data as Obsidian markdown |
| `/re` | Show this status |

### Data Architecture

- **Source of truth**: `~/Research-Vault/data/*.json`
- **Rendered views**: `~/Research-Vault/<Type>/*.md`
- **Schemas**: Documented in `plugins/re/schemas/`
- All skills output structured JSON that other agents/skills can consume
- Markdown is generated for human display only

### Quick Start

1. `/re:research "inventory management for SMBs"` — Find real pain points
2. `/re:competitors "inventory SaaS"` — Map the landscape
3. `/re:gaps "inventory management"` — Find unmet needs
4. `/re:validate "AI inventory forecasting"` — Validate your idea
5. `/re:export` — Render everything as Obsidian markdown
```

### 5. First Time Setup

If vault doesn't exist, create it:

```bash
mkdir -p ~/Research-Vault/{data,Research,Competitors,Gaps,Validation,Argentina,Templates}
```

Note: the `data/` directory is new in v2.0 — stores structured JSON.

## Important

- Keep output concise and actionable
- Show real file counts, not estimates
- Flag any MCP servers that need configuration
- Always show the quick start guide
- Highlight the JSON-first architecture for users who want to understand the data flow
