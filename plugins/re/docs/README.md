# RE - Research Engine v2.0

A Claude Code plugin for evidence-based startup market research with structured JSON data layer. Argentina-first focus, expandable to LATAM and global markets.

## Architecture

```
Parallel Researcher Agents → JSON partials (/tmp) → Merge → Vault JSON (source of truth)
                                                                    ↓
                                                            Markdown (user display)
                                                                    ↓
                                                            Obsidian export (rendered views)
```

### Key Design Decisions

- **JSON as source of truth**: All research data is stored as structured JSON in `~/Research-Vault/data/`. Markdown is a rendered view, not the source.
- **Parallel agents**: Each skill launches 2-4 researcher agents in parallel (by source cluster), then merges results.
- **Vault-first persistence**: Data is written to vault immediately, not to `/tmp`. Temp files are only used for in-progress partial results.
- **Agent-consumable output**: JSON schemas enable other plugins, skills, and workflows to consume research data programmatically.
- **Cross-session awareness**: Every skill checks the vault for prior research before starting, building on existing data.

## Philosophy

- **Evidence-based**: Every finding includes source URLs and confidence levels
- **Honest**: Flags thin data instead of inflating confidence
- **Argentina-first**: Deep understanding of AFIP, BCRA, MercadoLibre ecosystem
- **Free tools**: Built on Claude's built-in WebSearch/WebFetch + optional free MCP servers
- **Composable**: JSON output can be consumed by other agents, skills, and workflows

## Installation

### From GitHub

```bash
/plugin marketplace add facuzarate04/research-engine
/plugin install re@research-engine
```

### For development

```bash
git clone https://github.com/facuzarate04/research-engine.git
cd research-engine
claude --plugin-dir ./plugins/re
```

### MCP Servers (optional)

```bash
cp .mcp.json.example .mcp.json
# Edit .mcp.json and add your Brave Search API key
```

## Commands

| Command | Description |
|---------|-------------|
| `/re` | Show status, vault stats, and help |
| `/re:research <industry>` | Find real complaints, pain points, user feedback |
| `/re:competitors <niche>` | Map competitors, pricing, features, weaknesses |
| `/re:gaps <market>` | Cross-reference complaints vs existing solutions |
| `/re:validate <idea>` | Check demand, alternatives, barriers for an idea |
| `/re:argentina <sector>` | Argentina-specific market analysis |
| `/re:export` | Render JSON data as Obsidian markdown |

## Recommended Workflow

```
/re:research → /re:competitors → /re:gaps → /re:validate → /re:export
                                                              ↓
                                                     /re:argentina
                                                    (if AR-focused)
```

1. **Research** a broad industry to find pain points
2. **Map competitors** in the most promising niches
3. **Find gaps** between complaints and existing solutions
4. **Validate** specific ideas born from the gap analysis
5. **Export** everything to Obsidian for long-term reference

Each step reads prior results from the vault, so data accumulates and improves across steps.

## Data Architecture

### Vault Structure

```
Research-Vault/
├── data/                 # JSON source of truth
│   ├── research-*.json
│   ├── competitors-*.json
│   ├── gaps-*.json
│   ├── validate-*.json
│   └── argentina-*.json
├── Research/             # Rendered markdown (Obsidian)
├── Competitors/
├── Gaps/
├── Validation/
├── Argentina/
└── Templates/
```

### Data Schemas

Documented in `../schemas/`:

| Schema | Description |
|--------|-------------|
| `research.md` | Pain points, complaints, user feedback |
| `competitors.md` | Competitor profiles, pricing, features |
| `gaps.md` | Gap analysis with ranked scores |
| `validate.md` | Startup idea validation scorecard |
| `argentina.md` | Argentina-specific market brief |

### Consuming Data from Other Agents

Any agent, skill, or workflow can consume research data:

```
# Find research data
Glob("~/Research-Vault/data/*fintech*.json")

# Read structured data
Read("~/Research-Vault/data/research-fintech-2026-03-09.json")

# Parse JSON and use pain_points, competitors, gaps, etc.
```

## MCP Servers (Optional)

| Server | Purpose | Cost | Setup |
|--------|---------|------|-------|
| Brave Search | Extended web search (2,000 queries/month) | Free | [Setup Guide](setup-mcp.md) |
| Playwright | Browser automation for interactive pages | Free | [Setup Guide](setup-mcp.md) |

See [setup-mcp.md](setup-mcp.md) for detailed configuration.

## Confidence Levels

- **HIGH**: 5+ independent sources confirm this
- **MEDIUM**: 2-4 sources, or strong indirect evidence
- **LOW**: 1 source, or extrapolated from limited data

## Agents

| Agent | Purpose | Model | Output |
|-------|---------|-------|--------|
| Researcher | Deep web research across multiple platforms | sonnet | JSON |
| Analyst | Cross-reference data, identify patterns and gaps | inherit | JSON |
| Scraper | Extract pricing, features, reviews from URLs | haiku | JSON |

## Changelog

### v2.0.0

- JSON as source of truth (replaces markdown-first approach)
- Parallel multi-agent research (2-4 agents per skill)
- Vault-based persistence with `data/` directory
- Cross-session awareness (skills check for prior research)
- Agent-consumable output with documented schemas
- Export becomes a render operation (JSON → Obsidian markdown)

### v1.0.0

- Initial release with 7 commands
- 3 specialized agents (researcher, analyst, scraper)
- Obsidian vault export with bidirectional links
- Argentina-first focus

## License

MIT
