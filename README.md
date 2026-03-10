# Research Engine v2.0

A Claude Code plugin for evidence-based startup market research with structured JSON data layer.

## Install

### Quick install (one command)

```bash
curl -fsSL https://raw.githubusercontent.com/facuzarate04/research-engine/main/install.sh | bash
```

Then start Claude Code with the plugin:

```bash
claude --plugin-dir ~/.claude/plugins/re
```

### Alternative: marketplace

```bash
# Inside Claude Code, run:
/plugin marketplace add facuzarate04/research-engine
/plugin install re@research-engine
```

### For development

```bash
git clone https://github.com/facuzarate04/research-engine.git
cd research-engine
claude --plugin-dir ./plugins/re
```

### MCP servers (optional)

The plugin works out of the box with Claude's built-in WebSearch and WebFetch. For better results, add [Brave Search](https://api.search.brave.com/) (free, 2,000 queries/month):

```bash
cp .mcp.json.example .mcp.json
# Edit .mcp.json with your API key
```

### Verify

```
/re
```

## What This Does

- Searches Reddit, HN, G2, Capterra, Trustpilot for **real user complaints** (parallel agents)
- Maps **competitor landscapes** with pricing, features, and weaknesses
- Identifies **market gaps** by cross-referencing complaints with existing solutions
- **Validates startup ideas** with honest scorecards (including "likely dead" verdicts)
- **Argentina-first analysis** covering AFIP, BCRA, MercadoLibre, peso dynamics
- **Exports to Obsidian** with frontmatter, tags, and bidirectional links

## Commands

| Command | Description |
|---------|-------------|
| `/re` | Status and help |
| `/re:setup` | Set up your researcher profile (optional, 3 questions) |
| `/re:research <industry>` | Find complaints and pain points |
| `/re:competitors <niche>` | Map competitor landscape |
| `/re:gaps <market>` | Find unmet needs |
| `/re:validate <idea>` | Validate startup idea |
| `/re:argentina <sector>` | Argentina-specific analysis |
| `/re:export` | Render JSON as Obsidian markdown |

## Workflow

```
/re:research "topic" → /re:competitors "niche" → /re:gaps "market" → /re:validate "idea" → /re:export
```

Each step reads prior results from the vault, so data accumulates across steps.

## Architecture

```
Parallel Researchers → JSON (vault/data/) → Analyst → JSON → Markdown (user)
```

- **Source of truth**: `~/Research-Vault/data/*.json` — structured, agent-consumable
- **Rendered views**: `~/Research-Vault/<Type>/*.md` — human-readable Obsidian markdown
- **Cross-session**: Skills check vault for prior research automatically
- **Composable**: Other plugins/skills/workflows can read the JSON data directly

See [plugins/re/schemas/](plugins/re/schemas/) for JSON schema documentation and [examples](plugins/re/schemas/examples/) for sample output.

## Requirements

- [Claude Code CLI](https://claude.com/download)
- **No dependencies to install** — the plugin is pure markdown (prompts), no code, no packages
- Optional: [Brave Search API key](https://api.search.brave.com/) (free, 2,000 queries/month) — requires Node.js for `npx`
- Optional: [Playwright](https://playwright.dev/) for browser automation — requires Node.js for `npx`

## License

MIT
