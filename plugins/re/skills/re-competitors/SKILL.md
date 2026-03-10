---
name: re-competitors
description: Map competitors, pricing, features, and weaknesses in a niche. Triggers on /re:competitors.
---

# RE Competitors Skill

Map competitors, pricing, features, and weaknesses in a niche.

## Trigger

`/re:competitors <niche>`

Examples:
- `/re:competitors "inventory management SaaS"`
- `/re:competitors "accounting software for freelancers"`
- `/re:competitors "last-mile delivery platforms Argentina"`

## Purpose

Find and analyze existing solutions in a market niche. Extract pricing, features, ratings, and common complaints. Produce a structured JSON competitor landscape for consumption by other agents/skills, plus a markdown summary for the user.

## Process

### 1. Initialize

```bash
mkdir -p /tmp/re-research
mkdir -p ~/Research-Vault/data
```

Set the niche from `$ARGUMENTS`. If no niche provided, ask the user using `AskUserQuestion`.

Generate a URL-safe slug from the niche.

### 2. Load Researcher Context

```bash
cat ~/Research-Vault/context.json 2>/dev/null
```

If context exists, use it silently:
- Filter by `preferences.focus_segments` when relevant
- Skip competitors in `preferences.known_competitors` (already known)
- If `geography` is `argentina`/`latam`, include local competitors automatically
- Adjust target market focus based on `profile.business_type`

### 3. Check for Prior Research

```bash
ls ~/Research-Vault/data/*competitors*<slug>*.json 2>/dev/null
ls ~/Research-Vault/data/*research*<slug>*.json 2>/dev/null
```

If prior competitor data exists, read it. If prior research (pain points) exists, use it to inform what complaints to look for in reviews.

### 4. Discover Competitors

Use the `Agent` tool to launch a **researcher** agent (subagent_type: general-purpose, model: sonnet) to find competitors:

**Search Queries:**
1. `best <niche> software 2025 2026` — general discovery
2. `<niche> alternatives comparison` — comparison articles
3. `site:g2.com <niche> category` — G2 category pages
4. `site:capterra.com <niche>` — Capterra listings
5. `<niche> "vs" comparison` — head-to-head comparisons
6. `<niche> startup funding crunchbase` — funded competitors

**For each competitor found**, the agent must return a JSON array of:
```json
[
  { "name": "...", "url": "...", "description": "...", "target_market": "..." }
]
```

Write to `/tmp/re-research/<slug>/discovery.json`.

### 5. Deep Dive — Parallel Scraping

Scale the number of scrapers based on competitors found:

- **Narrow niche** (3-5 competitors found): Scrape **top 3**. Target: ~10-15 tool calls total.
- **Standard niche** (6-10 competitors): Scrape **top 5**. Target: ~20-25 tool calls total.
- **Broad niche** (10+ competitors): Scrape **top 8 max**. Target: ~30-40 tool calls total.

Each scraper should make **3-5 tool calls max** (pricing page + features page + review page).

For the top competitors, launch **parallel scraper agents** (subagent_type: general-purpose, model: haiku) — one per competitor. Launch ALL in a single message:

Each scraper agent receives:
- Competitor name and URL
- Instructions to scrape: pricing page, features page, G2/Capterra reviews
- Output path: `/tmp/re-research/<slug>/comp-<name-slug>.json`
- Must follow the scraper agent definition and output the competitor JSON structure

### 6. Merge and Build Landscape

After all scraper agents return, read all partial JSONs:

```bash
ls /tmp/re-research/<slug>/comp-*.json
```

Build the final competitors JSON:
1. Combine all competitor profiles
2. Assign sequential IDs (comp-001, comp-002, etc.)
3. Derive `market_observations` by analyzing across competitors:
   - Pricing trends (median price, range, models used)
   - Feature gaps (what no competitor does well)
   - Underserved segments (who's being ignored)
4. Set `confidence` based on data completeness

### 7. Write Final JSON to Vault

```
~/Research-Vault/data/competitors-<slug>-YYYY-MM-DD.json
```

This is the **source of truth**.

### 8. Present Markdown Summary to User

```markdown
## Competitor Landscape: <niche>

**Date**: YYYY-MM-DD
**Competitors Found**: X total, Y analyzed in depth
**Data file**: `~/Research-Vault/data/competitors-<slug>-YYYY-MM-DD.json`

### Comparison Matrix

| Company | Pricing | Rating | Target | Strengths | Weaknesses |
|---------|---------|--------|--------|-----------|------------|
| <Name> | $X-Y/mo | X.X/5 | SMB | <top strength> | <top weakness> |

### Detailed Profiles

#### 1. <Competitor Name>
- **URL**: <url>
- **Pricing**: Free / $X / $Y / Enterprise
- **G2 Rating**: X.X/5 (Y reviews)
- **Strengths**: <list>
- **Weaknesses**: <list with sources>

### Market Observations

- **Pricing trends**: <analysis>
- **Feature gaps**: <analysis>
- **Underserved segments**: <analysis>

### Suggested Next Steps

- `/re:gaps "<market>"` to find unmet needs
- `/re:validate "<idea>"` if you have a specific angle
```

### 9. Cleanup Temp Files

```bash
rm -rf /tmp/re-research/<slug>/
```

## Important

- Verify pricing data is current — note if pricing page was last updated long ago
- Do NOT include competitors you can't verify actually exist (check their website loads)
- If a competitor's pricing is hidden behind "Contact Sales", note it as "Custom/Contact"
- Focus on the TOP 5-8 competitors, not an exhaustive list
- Include both direct competitors and adjacent solutions
- For Argentine markets, include local competitors AND international ones available in AR
- The JSON file in the vault is the PRIMARY output — schema compliance is critical
