---
name: re-export
description: Save research findings to Obsidian vault with structured markdown and bidirectional links. Triggers on /re:export.
---

# RE Export Skill

Render research JSON data as Obsidian-compatible markdown files.

## Trigger

`/re:export`

No arguments needed — exports all research data from the vault.

## Purpose

Read structured JSON files from the vault's `data/` directory and render them as human-readable Obsidian markdown files with proper frontmatter, tags, and bidirectional wikilinks. The JSON remains the source of truth; markdown files are rendered views.

## Process

### 1. Gather Data Files

Find all JSON data files:

```bash
ls -t ~/Research-Vault/data/*.json 2>/dev/null
```

If no JSON files found:

```markdown
No research data found in vault. Run one of these first:
- `/re:research "<industry>"` — Find complaints and pain points
- `/re:competitors "<niche>"` — Map competitor landscape
- `/re:gaps "<market>"` — Cross-reference complaints vs solutions
- `/re:validate "<idea>"` — Validate a specific idea
- `/re:argentina "<sector>"` — Argentina-specific analysis
```

### 2. Check for Already-Exported Files

For each JSON file, check if a corresponding markdown already exists:

```bash
ls ~/Research-Vault/<Type>/<filename>.md 2>/dev/null
```

Only render markdown for JSON files that are new or have been updated since last export. Compare JSON file modification time vs markdown file modification time.

### 3. Ensure Vault Structure

```bash
mkdir -p ~/Research-Vault/{Research,Competitors,Gaps,Validation,Argentina,Templates}
```

### 4. Render Each JSON to Markdown

For each JSON data file, read it and generate an Obsidian markdown file.

#### Folder Mapping

| JSON `type` field | Vault Folder |
|-------------------|--------------|
| research | Research/ |
| competitors | Competitors/ |
| gaps | Gaps/ |
| validate | Validation/ |
| argentina | Argentina/ |

#### File Naming

```
YYYY-MM-DD-<type>-<slug>.md
```

From JSON fields: `date`, `type`, `slug`.

#### Frontmatter

Generate YAML frontmatter from JSON metadata:

```yaml
---
title: "<type>: <topic/niche/market/idea/sector>"
date: <date from JSON>
type: <type from JSON>
industry: "<topic/niche/market>"
tags:
  - research
  - <industry slug>
  - <type>
  - confidence-<confidence>
confidence: <confidence from JSON>
status: complete
source_data: "data/<json-filename>"
related:
  - "[[related-note-name]]"
---
```

#### Body Content

Render the JSON data into human-readable markdown. Each type has its own rendering:

**Research type**: Render `pain_points` as numbered list with quotes, `market_signals` as bullet list, `data_gaps` as "What We Couldn't Find" section.

**Competitors type**: Render comparison matrix table, detailed profiles for each competitor, market observations section.

**Gaps type**: Render gap rankings table, detailed gap analysis with evidence and opportunity, non-gaps section.

**Validate type**: Render scorecard table, existing solutions table, barriers assessment, honest take, kill criteria checklist.

**Argentina type**: Render regulatory table, local competitors table, ML ecosystem, currency analysis, export potential table, honest assessment.

#### Source Data Reference

Always include at the bottom:

```markdown
---
*Source data*: `data/<json-filename>`
*Generated from structured research data — edit the JSON source for corrections.*
```

### 5. Add Bidirectional Links

When rendering, detect related files by matching slugs across JSON files:

- Research notes link to competitors: `See also: [[YYYY-MM-DD-competitors-<slug>]]`
- Competitor notes link to research: `Based on: [[YYYY-MM-DD-research-<slug>]]`
- Gap analysis links to both
- Validation links to all prior research
- Argentina links to relevant research and competitors

Use `related` frontmatter field AND inline `[[wikilinks]]`.

### 6. Create/Update Index Note

If multiple files were exported, create or update an index:

**File**: `~/Research-Vault/YYYY-MM-DD-<topic>-index.md`

```markdown
---
title: "Research Index: <topic>"
date: YYYY-MM-DD
type: index
tags:
  - index
  - <topic>
---

# Research Index: <topic>

## Data Files

| Type | JSON Source | Markdown | Confidence |
|------|-----------|----------|------------|
| Research | `data/<file>.json` | [[rendered-note]] | HIGH |
| Competitors | `data/<file>.json` | [[rendered-note]] | MEDIUM |

## Key Findings

- <Top 3 bullet points from gaps or validation>

## Next Steps

- <Recommended follow-up actions>
```

### 7. Confirm Export

```markdown
## Research Exported to Obsidian

**Vault**: ~/Research-Vault/

### Files Rendered

| JSON Source | Markdown Output | Folder |
|------------|----------------|--------|
| `data/<file>.json` | `<Type>/<file>.md` | <Type>/ |

### How to Use

1. Open Obsidian → point to `~/Research-Vault/`
2. JSON data files are in `data/` — these are the source of truth
3. Markdown files are rendered views — re-run `/re:export` to refresh
4. Use Graph View to see connections between research notes
5. Edit JSON sources for corrections, then re-export
```

## Important

- JSON files in `data/` are the SOURCE OF TRUTH — never modify them during export
- Markdown files are RENDERED VIEWS — they can be regenerated anytime
- ALWAYS include proper YAML frontmatter
- Use `[[wikilinks]]` for bidirectional links
- Do NOT overwrite existing markdown if JSON hasn't changed
- Keep filenames URL-safe (lowercase, hyphens, no special characters)
- Include `source_data` in frontmatter so users know where the data came from
- Do NOT delete JSON files — they are permanent records
