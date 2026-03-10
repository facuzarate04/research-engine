---
name: re-research
description: Find real complaints, pain points, and user feedback for an industry or topic. Triggers on /re:research.
---

# RE Research Skill

Find real complaints, pain points, and user feedback for an industry or topic.

## Trigger

`/re:research <industry/topic>`

Examples:
- `/re:research "inventory management for SMBs"`
- `/re:research "accounting software in Argentina"`
- `/re:research "last-mile delivery logistics"`

## Purpose

Search the web for real user complaints, pain points, feature requests, and market signals across multiple platforms. Produces structured JSON data for consumption by other agents/skills, plus a markdown summary for the user.

## Process

### 1. Initialize Research Session

```bash
mkdir -p /tmp/re-research
mkdir -p ~/Research-Vault/data
```

Set the research topic from `$ARGUMENTS`. If no topic provided, ask the user using `AskUserQuestion`.

Generate a URL-safe slug from the topic (e.g., "inventory management for SMBs" → "inventory-management-smbs").

### 2. Load Researcher Context

Check for user context:

```bash
cat ~/Research-Vault/context.json 2>/dev/null
```

**If context exists**: Read it silently. Use it to adjust behavior:
- If `geography` is `argentina` or `latam`, automatically include LATAM agent
- If `preferences.avoid_segments` includes segments, skip those in search queries
- If `preferences.known_competitors` has entries, don't waste time re-discovering them
- If `notes` has relevant info, factor it into search strategy

**If context doesn't exist AND this is the first research ever** (no prior JSON files in vault): While launching the researcher agents (step 4), simultaneously ask the user 3 quick questions using `AskUserQuestion`. Ask all 3 in a SINGLE question to minimize interruption:

```
Quick setup (helps me research better — answer in one message or press enter to skip):

1. What kind of business? (SaaS / marketplace / service / not sure)
2. Your situation? (solo dev / small team / company / just researching)
3. Where? (Argentina / LATAM / global)
```

If the user responds, write `~/Research-Vault/context.json` following the context schema. If they skip, proceed without context — don't ask again.

**If context doesn't exist but prior research exists**: Don't ask. The user chose not to set up context.

### 3. Check for Prior Research

Before launching any searches, check the vault for existing research on this topic:

```bash
ls ~/Research-Vault/data/*<slug>*.json 2>/dev/null
```

If prior research exists:
- Read the JSON files
- Inform the user what was found
- Focus new research on gaps and updates rather than repeating

### 4. Determine Effort Level

Scale the number of agents based on topic complexity:

- **Narrow topic** (e.g., "barcode scanning apps"): Launch **2 agents** (Reddit+Forums, Reviews). Skip HN and LATAM unless relevant. Target: ~15-20 tool calls total.
- **Standard topic** (e.g., "inventory management for SMBs"): Launch **3 agents** (Reddit+Forums, Reviews, HN+Tech). Target: ~25-35 tool calls total.
- **Broad/LATAM topic** (e.g., "e-commerce logistics in Argentina"): Launch **4 agents** (all clusters including LATAM). Target: ~35-45 tool calls total.

Each agent should make **5-10 tool calls max** (3-5 searches + 2-5 fetches). Stop after 3 failed searches on a source type.

### 5. Launch Parallel Researcher Agents

Use the `Agent` tool to launch **multiple researcher agents in parallel**, each focused on a different source cluster. Launch them all in a SINGLE message with multiple Agent tool calls:

**Agent 1: Reddit & Forums** (subagent_type: general-purpose, model: sonnet)
- `site:reddit.com <topic> complaints OR frustrating OR hate OR switched from`
- `<topic> forum complaints OR problems`
- For top 3 results, use WebFetch to extract deeper content
- Write output to `/tmp/re-research/<slug>/reddit.json`

**Agent 2: Review Sites** (subagent_type: general-purpose, model: sonnet)
- `site:g2.com <topic> reviews negative`
- `site:capterra.com <topic> cons OR disadvantages`
- `site:trustpilot.com <topic> review`
- For top 3 results, use WebFetch to extract deeper content
- Write output to `/tmp/re-research/<slug>/reviews.json`

**Agent 3: HN & Tech** (subagent_type: general-purpose, model: sonnet)
- `site:news.ycombinator.com <topic> problems OR issues OR alternative`
- `<topic> "I wish" OR "why can't" OR "frustrated with"`
- `<topic> Google Trends` for demand signals
- Write output to `/tmp/re-research/<slug>/hn-tech.json`

**Agent 4: LATAM Sources** (subagent_type: general-purpose, model: sonnet) — ONLY for Latin American topics
- `<topic> Argentina quejas OR problemas OR alternativas`
- `<topic> opinion OR review site:mercadolibre.com.ar`
- `<topic> Latinoamerica OR LATAM problemas`
- Write output to `/tmp/re-research/<slug>/latam.json`

Each agent MUST follow the researcher agent definition and write valid JSON following the research schema. Each partial JSON should have the same structure as the full research schema but only covering their assigned platforms.

### 6. Merge and Synthesize

After all agents return, read the partial JSON files:

```bash
ls /tmp/re-research/<slug>/*.json
```

Merge all findings into a single research JSON:
1. Combine all `pain_points` arrays, deduplicating by similarity
2. Merge `market_signals` arrays
3. Combine `data_gaps`
4. Update `platforms_searched` to reflect all covered platforms
5. Recalculate `confidence` based on total evidence
6. Increment `frequency` for pain points found by multiple agents
7. Assign sequential `id` values (pp-001, pp-002, etc.)
8. Rank pain points by frequency (highest first)

### 7. Write Final JSON to Vault

Write the merged JSON to the vault:

```
~/Research-Vault/data/research-<slug>-YYYY-MM-DD.json
```

Use the `Write` tool. This is the **source of truth** — all other outputs derive from it.

### 8. Present Markdown Summary to User

Display a human-readable summary derived from the JSON:

```markdown
## Research: <topic>

**Date**: YYYY-MM-DD
**Sources Searched**: X results across Y platforms
**Overall Confidence**: HIGH / MEDIUM / LOW
**Data file**: `~/Research-Vault/data/research-<slug>-YYYY-MM-DD.json`

### Top Pain Points

1. **<Pain Point>** [HIGH/MED/LOW confidence]
   > "<actual user quote>" - [Source](URL)
   - Mentioned by X independent sources
   - Severity: Annoying / Blocking / Dealbreaker

2. **<Pain Point>** [HIGH/MED/LOW confidence]
   > "<quote>" - [Source](URL)
   - Details...

### Market Signals

- <Signal with source>
- <Trend with evidence>

### What We Couldn't Find

- <Gaps in the research>

### Suggested Next Steps

- `/re:competitors "<niche>"` to map existing solutions
- `/re:gaps "<market>"` to cross-reference with solutions
```

### 9. Cleanup Temp Files

After writing the final JSON to vault, clean up:

```bash
rm -rf /tmp/re-research/<slug>/
```

## Important

- NEVER fabricate quotes, data points, or sources
- ALWAYS include source URLs for every finding
- If data is thin (< 3 sources), say so explicitly - don't inflate
- Search in BOTH English and Spanish for Latin American topics
- Do NOT use Brave Search MCP unless the user has confirmed it's configured - default to WebSearch
- Flag when a market might be too niche for reliable online data
- The JSON file in the vault is the PRIMARY output — the markdown is just a summary for display
- Other skills and agents will consume the JSON, so schema compliance is critical
