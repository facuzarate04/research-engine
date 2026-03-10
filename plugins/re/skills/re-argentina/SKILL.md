---
name: re-argentina
description: Argentina-specific market analysis including regulations, local competitors, and export potential. Triggers on /re:argentina.
---

# RE Argentina Skill

Argentina-specific market analysis.

## Trigger

`/re:argentina <sector>`

Examples:
- `/re:argentina "fintech"`
- `/re:argentina "e-commerce logistics"`
- `/re:argentina "SaaS for accountants"`
- `/re:argentina "agricultural tech"`

## Purpose

Analyze a sector specifically for the Argentine market. Covers regulations (AFIP, BCRA, CACE), local competitors, MercadoLibre ecosystem, currency/inflation dynamics, and LATAM export potential. Outputs structured JSON + markdown summary.

## Process

### 1. Initialize

```bash
mkdir -p /tmp/re-research
mkdir -p ~/Research-Vault/data
```

Set the sector from `$ARGUMENTS`. If not provided, ask using `AskUserQuestion`.

Generate a URL-safe slug.

### 2. Load Researcher Context

```bash
cat ~/Research-Vault/context.json 2>/dev/null
```

If context exists, use it silently:
- Reference `profile.business_type` when assessing regulatory requirements (SaaS vs marketplace have different compliance needs)
- Use `profile.team` to assess export feasibility (solo = harder to manage multi-country compliance)
- Check `preferences.industries_explored` for related prior research

### 3. Check Vault for Prior Research

```bash
ls ~/Research-Vault/data/*<slug>*.json 2>/dev/null
```

Read any prior research, competitor, or gap data for this sector. It enriches the Argentina analysis.

### 4. Determine Effort Level and Launch Agents

Scale based on sector complexity:

- **Well-known sector** (e.g., "fintech", "e-commerce"): Launch **3 agents** (all clusters). Target: ~30-40 tool calls total.
- **Niche sector** (e.g., "agricultural IoT"): Launch **2 agents** (merge Regulatory + Local Market into one). Target: ~20-25 tool calls total.

Each agent should make **7-12 tool calls max**. Stop after 3 failed searches on a source type.

Launch all in a SINGLE message using the `Agent` tool:

**Agent 1: Regulatory** (subagent_type: general-purpose, model: sonnet)
- `Argentina regulacion <sector> AFIP`
- `Argentina <sector> BCRA normativa`
- `Argentina <sector> ley OR decreto 2024 2025 2026`
- `CACE <sector> Argentina`
- `Argentina <sector> habilitacion OR registro OR licencia`
- `"monotributo" OR "responsable inscripto" <sector>`
- Write to `/tmp/re-research/<slug>/regulatory.json`

**Agent 2: Local Competitors & ML Ecosystem** (subagent_type: general-purpose, model: sonnet)
- `<sector> Argentina software OR plataforma OR herramienta`
- `<sector> Argentina startup OR emprendimiento`
- `site:mercadolibre.com.ar <sector>`
- `<sector> Argentina "caso de exito" OR review`
- `site:crunchbase.com <sector> Argentina`
- MercadoLibre API/ecosystem analysis
- Write to `/tmp/re-research/<slug>/local-market.json`

**Agent 3: Export & LATAM Expansion** (subagent_type: general-purpose, model: sonnet)
- `<sector> LATAM OR Latinoamerica expansion`
- `<sector> Brazil OR Mexico OR Colombia OR Chile regulations`
- `<sector> Argentina export software services`
- Currency/pricing analysis for each LATAM market
- Write to `/tmp/re-research/<slug>/export.json`

### 5. Build Argentina JSON

After all agents return, read partial results and build the complete Argentina analysis:

1. Parse regulatory findings into structured `regulatory` object
2. Build `local_competitors` array from local market data
3. Assess `mercadolibre` ecosystem opportunity
4. Analyze `currency_pricing` dynamics
5. Build `export_potential` with per-country assessments
6. Write `honest_assessment` (2-3 paragraphs)

### 6. Write Final JSON to Vault

```
~/Research-Vault/data/argentina-<slug>-YYYY-MM-DD.json
```

Follow the argentina schema.

### 7. Present Markdown Summary to User

```markdown
## Argentina Market Brief: <sector>

**Date**: YYYY-MM-DD
**Confidence**: HIGH / MEDIUM / LOW
**Data file**: `~/Research-Vault/data/argentina-<slug>-YYYY-MM-DD.json`

### Regulatory Environment

| Regulation | Authority | Impact | Status |
|------------|-----------|--------|--------|
| <regulation> | AFIP/BCRA | HIGH/MED/LOW | Active/Proposed |

**Key Requirements**: <list>
**Regulatory Risk**: LOW / MEDIUM / HIGH

### Local Competitors

| Company | Focus | Size | Strengths | Weaknesses |
|---------|-------|------|-----------|------------|

### MercadoLibre Ecosystem

- **Opportunity Level**: HIGH / MEDIUM / LOW / NOT APPLICABLE
- **ML Integration**: YES / NO
- **Mercado Pago**: <relevance>

### Currency & Pricing

- **Local pricing model**: <analysis>
- **USD sensitivity**: <analysis>
- **Payment methods**: <common methods>
- **Inflation strategy**: <competitor approaches>

### Export Potential

| Market | Fit | Regulatory Barrier | Notes |
|--------|-----|-------------------|-------|
| Brazil | HIGH/MED/LOW | HIGH/MED/LOW | <notes> |
| Mexico | HIGH/MED/LOW | HIGH/MED/LOW | <notes> |
| Colombia | HIGH/MED/LOW | HIGH/MED/LOW | <notes> |
| Chile | HIGH/MED/LOW | HIGH/MED/LOW | <notes> |

**Can scale without physical presence**: YES / PARTIALLY / NO

### Honest Assessment

<2-3 paragraphs>

### Suggested Next Steps

- `/re:validate "<specific idea>"` to test a concept
- `/re:export` to save findings
```

### 8. Cleanup

```bash
rm -rf /tmp/re-research/<slug>/
```

## Important

- Always search in BOTH Spanish and English
- Argentine regulations change frequently — note dates of regulatory info
- AFIP/BCRA websites are hard to navigate — cross-reference with news
- Don't assume USD pricing works for Argentine SMBs
- Dollar dynamics (MEP/CCL) matter for any USD service
- MercadoLibre is THE platform — ignoring it for consumer products is a mistake
- Be honest about doing business in Argentina (bureaucracy, inflation, controls)
- JSON in vault is the PRIMARY output
