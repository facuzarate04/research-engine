# Research Engine Data Schemas

This directory documents the JSON schemas used for structured data exchange between agents.

## Architecture

```
Researcher Agents  →  JSON (vault/data/)  →  Analyst Agent  →  JSON (vault/data/)
                                                                      ↓
                                                               Markdown (user display)
                                                                      ↓
                                                               Obsidian export (vault/)
```

## Source of Truth

All structured data lives in:
```
~/Research-Vault/data/<type>-<slug>-YYYY-MM-DD.json
```

Markdown files in the vault are **rendered views** of the JSON data, not the source of truth.

## Schema Files

| Schema | Used By | Description |
|--------|---------|-------------|
| `research.md` | re-research skill | Pain points, complaints, user feedback |
| `competitors.md` | re-competitors skill | Competitor profiles, pricing, features |
| `gaps.md` | re-gaps skill | Gap analysis with rankings |
| `validate.md` | re-validate skill | Startup idea validation scorecard |
| `argentina.md` | re-argentina skill | Argentina-specific market brief |

## Conventions

- All dates use ISO 8601 format: `YYYY-MM-DD`
- All URLs must be actual URLs, never fabricated
- Confidence levels: `high`, `medium`, `low`
- Severity levels: `blocking`, `annoying`, `minor`
- Frequency: integer count of independent sources
- Empty arrays `[]` preferred over omitting fields
- `null` for fields that were searched but not found
