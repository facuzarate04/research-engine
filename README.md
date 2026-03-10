# Research Engine

Market research that doesn't sugarcoat. A Claude Code plugin that searches the real web for complaints, competitors, and gaps — then tells you if your idea has a chance or not.

## What it does

You give it a topic. It searches Reddit, Hacker News, G2, Capterra, Trustpilot, and more — in parallel — to find what people actually complain about. Then it maps competitors, finds gaps nobody's solving, and gives your idea an honest score.

It will tell you "likely dead" if that's what the evidence says.

### Example

```
/re:research "inventory management for small businesses"
```

Output: ranked pain points with real quotes and source URLs, confidence levels, and what it couldn't find.

```
/re:competitors "inventory SaaS"
```

Output: pricing tables, feature comparison, G2 ratings, top complaints per competitor.

```
/re:gaps "inventory management"
```

Output: ranked gaps between what people want and what exists, scored by frequency, severity, and willingness to pay.

```
/re:validate "real-time inventory sync for multi-location SMBs"
```

Output: honest scorecard — demand signal, competition, barriers, feasibility, revenue potential. Overall verdict.

## Install

### One command

```bash
curl -fsSL https://raw.githubusercontent.com/facuzarate04/research-engine/main/install.sh | bash
```

Then:

```bash
claude --plugin-dir ~/.claude/plugins/re
```

### Or via marketplace

```bash
# Inside Claude Code:
/plugin marketplace add facuzarate04/research-engine
/plugin install re@research-engine
```

### Verify it works

```
/re
```

## Commands

| Command | What it does |
|---------|-------------|
| `/re` | Show status and help |
| `/re:setup` | Quick profile setup (3 questions, optional) |
| `/re:research "topic"` | Find real complaints and pain points |
| `/re:competitors "niche"` | Map competitors with pricing and reviews |
| `/re:gaps "market"` | Find what nobody solves well |
| `/re:validate "idea"` | Get an honest score for your idea |
| `/re:argentina "sector"` | Argentina-specific: regulations, local competitors, LATAM export |
| `/re:export` | Save everything to Obsidian |

## How to use it

### Quick research

Just run a command. No setup needed.

```
/re:research "accounting software for freelancers"
```

### Full workflow

For thorough market validation, run them in order — each step builds on the previous:

```
/re:research "topic"        Find the pain points
        ↓
/re:competitors "niche"     See who's solving them (or not)
        ↓
/re:gaps "market"           Find what's missing
        ↓
/re:validate "idea"         Test your specific angle
        ↓
/re:export                  Save to Obsidian
```

### Personalized research

Run `/re:setup` once to tell it about you (solo founder? Argentina? bootstrapping?) — it adjusts search strategy and scoring automatically. Or skip it — it'll ask on your first research.

## What makes it different

**It's honest.** Every finding has a source URL. If data is thin, it says so. "Likely dead" is a valid conclusion.

**It remembers.** Research is saved as structured data. Next session, it picks up where you left off instead of starting from scratch.

**It's composable.** Output is structured JSON that other Claude Code plugins and workflows can consume. Markdown is just the display layer.

**No dependencies.** Pure markdown prompts — no packages, no build step, no API keys required. Just Claude Code.

## Optional: Better search

For more comprehensive results, add Brave Search (free, 2,000 queries/month):

```bash
cp .mcp.json.example .mcp.json
# Add your API key from https://api.search.brave.com/
```

## For developers

### Architecture

```
Parallel Researcher Agents → JSON (~/Research-Vault/data/) → Analyst → JSON → Markdown
```

- **Schemas**: [plugins/re/schemas/](plugins/re/schemas/) — documented JSON contracts for each research type
- **Examples**: [plugins/re/schemas/examples/](plugins/re/schemas/examples/) — sample output files
- **Agents**: 3 specialized (researcher, analyst, scraper) with defined roles
- **Vault**: `~/Research-Vault/` — JSON source of truth + rendered Obsidian markdown

### Consuming data from other plugins

```bash
# Find research data
Glob("~/Research-Vault/data/*fintech*.json")

# Read it
Read("~/Research-Vault/data/research-fintech-2026-03-09.json")
```

### Contributing

```bash
git clone https://github.com/facuzarate04/research-engine.git
cd research-engine
claude --plugin-dir ./plugins/re
```

## License

MIT
