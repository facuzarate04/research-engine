---
name: re-gaps
description: Cross-reference complaints vs existing solutions to find unmet needs. Triggers on /re:gaps.
---

# RE Gaps Skill

Cross-reference complaints with existing solutions to find unmet needs.

## Trigger

`/re:gaps <market>`

Examples:
- `/re:gaps "inventory management"`
- `/re:gaps "accounting software Argentina"`
- `/re:gaps "delivery logistics SMBs"`

## Purpose

Cross-reference user complaints (from `/re:research`) with existing solutions (from `/re:competitors`) to identify gaps — things people complain about that no one solves well. Reads structured JSON from vault, produces ranked gap analysis as JSON, displays markdown summary.

## Process

### 1. Initialize

```bash
mkdir -p ~/Research-Vault/data
```

Set the market from `$ARGUMENTS`. If not provided, ask using `AskUserQuestion`.

Generate a URL-safe slug.

### 2. Load Researcher Context

```bash
cat ~/Research-Vault/context.json 2>/dev/null
```

If context exists, use it silently:
- Weight gaps by feasibility given user's profile (solo + bootstrap = penalize capital-heavy gaps)
- If `preferences.focus_segments` is set, highlight gaps in those segments
- Note when a gap is outside the user's stated preferences (but still show it — evidence trumps preferences)

### 3. Load Input Data from Vault

This skill depends on prior research. Check for JSON data:

```bash
ls ~/Research-Vault/data/research-*<slug>*.json 2>/dev/null
ls ~/Research-Vault/data/competitors-*<slug>*.json 2>/dev/null
```

**If both exist**: Read the JSON files — this is the ideal case.

**If only research exists**: Inform the user and proceed with limited analysis.

**If neither exists**: Inform the user:

```markdown
No previous research data found in vault. For best results, run these first:
- `/re:research "<topic>"` — to gather complaints
- `/re:competitors "<niche>"` — to map existing solutions

Proceeding with fresh condensed research (results will be less comprehensive).
```

If no prior data, run a condensed version: launch a single researcher agent to do a quick search, write results to vault, then proceed.

### 4. Launch Analyst Agent

Use the `Agent` tool to launch an **analyst** agent (subagent_type: general-purpose) with:

**Input**: Provide the analyst with:
- Path to research JSON file(s)
- Path to competitors JSON file(s)
- Instructions to read these files and cross-reference

**Analysis Instructions**:
1. Read all input JSON files
2. For each pain point in the research data, check if any competitor in the competitors data addresses it
3. Categorize each as: `unaddressed`, `poorly_addressed`, `too_expensive`, `addressed`
4. For gaps (unaddressed/poorly_addressed/too_expensive), calculate score using the formula:
   ```
   score = (frequency * 3 + severity * 4 + pay_signal * 3) / 10
   ```
5. Rank gaps by score (highest first)
6. Identify non-gaps (well-served areas)
7. Write output JSON to: `~/Research-Vault/data/gaps-<slug>-YYYY-MM-DD.json`

The analyst MUST follow the analyst agent definition and gaps schema.

### 5. Verify Output

After the analyst returns, read the output JSON to verify it was written correctly:

```bash
cat ~/Research-Vault/data/gaps-<slug>-YYYY-MM-DD.json | head -5
```

### 6. Present Markdown Summary to User

Read the gaps JSON and display a human-readable summary:

```markdown
## Gap Analysis: <market>

**Date**: YYYY-MM-DD
**Data Sources**: X complaint sources, Y competitors analyzed
**Overall Confidence**: HIGH / MEDIUM / LOW
**Data file**: `~/Research-Vault/data/gaps-<slug>-YYYY-MM-DD.json`

### Gap Rankings

| Rank | Gap | Status | Frequency | Severity | Pay Signal | Score |
|------|-----|--------|-----------|----------|------------|-------|
| 1 | <gap> | Unaddressed | HIGH | Blocking | YES | 9/10 |
| 2 | <gap> | Poorly addressed | HIGH | Annoying | MAYBE | 7/10 |

### Detailed Gap Analysis

#### Gap #1: <Name>

**Status**: Unaddressed
**Evidence**:
- "<quote>" - [Source](URL)
- Mentioned by X independent sources

**Current Solutions**:
- <Competitor>: Doesn't offer this
- <Competitor>: Attempts but users report issues

**Opportunity**:
- Target users: <who>
- Willingness to pay: <evidence>
- Feasibility: <assessment>

### Non-Gaps (Well-Served Areas)

- <Area>: Well-solved by <competitors>

### Suggested Next Steps

- `/re:validate "<specific idea based on top gap>"` to test feasibility
- `/re:argentina "<sector>"` if targeting Argentine market
- `/re:export` to save all findings to Obsidian
```

## Important

- This skill reads JSON from vault — it does NOT re-do research unless no data exists
- NEVER invent gaps that aren't supported by the complaint data in the JSON
- A gap must have at least 2 independent sources (frequency >= 2) to be ranked
- Be honest about confidence — thin input data means low confidence output
- "Unaddressed" means genuinely unaddressed based on competitor data
- Score formula: `(frequency * 3 + severity * 4 + pay_signal * 3) / 10`
- The JSON in vault is the PRIMARY output — other skills consume it
