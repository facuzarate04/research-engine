# Gaps Schema

JSON schema for gap analysis (cross-referencing complaints vs solutions).

## File Location

```
~/Research-Vault/data/gaps-<slug>-YYYY-MM-DD.json
```

## Schema

```json
{
  "schema_version": "2.0",
  "type": "gaps",
  "market": "inventory management",
  "slug": "inventory-management",
  "date": "2026-03-09",
  "confidence": "high | medium | low",
  "input_sources": {
    "research_file": "research-inventory-management-smbs-2026-03-09.json",
    "competitors_file": "competitors-inventory-management-saas-2026-03-09.json"
  },
  "gaps": [
    {
      "id": "gap-001",
      "rank": 1,
      "title": "No real-time multi-warehouse sync",
      "status": "unaddressed | poorly_addressed | too_expensive | addressed",
      "score": 9.0,
      "scoring": {
        "frequency": 3,
        "severity": 3,
        "pay_signal": 3,
        "formula": "(frequency*3 + severity*4 + pay_signal*3) / 10"
      },
      "evidence": {
        "pain_point_ids": ["pp-001", "pp-003"],
        "complaint_count": 8,
        "quotes": [
          {
            "text": "We lost $5k because inventory showed in-stock at warehouse A but was actually at B",
            "source_url": "https://...",
            "source_platform": "reddit"
          }
        ]
      },
      "current_solutions": [
        {
          "competitor_id": "comp-001",
          "competitor_name": "CompanyA",
          "coverage": "none | partial | full",
          "notes": "Doesn't offer multi-warehouse at all"
        },
        {
          "competitor_id": "comp-003",
          "competitor_name": "CompanyC",
          "coverage": "partial",
          "notes": "Has it but users report 24h sync delay"
        }
      ],
      "opportunity": {
        "target_users": "SMBs with 2-5 warehouse locations",
        "willingness_to_pay": "yes | maybe | no",
        "pay_evidence": "Multiple users mention paying $50+/mo for this alone",
        "technical_feasibility": "high | medium | low",
        "feasibility_notes": "WebSocket-based sync is well-understood tech"
      }
    }
  ],
  "non_gaps": [
    {
      "area": "Basic inventory tracking",
      "status": "well_served",
      "served_by": ["CompanyA", "CompanyB", "CompanyC"]
    }
  ],
  "metadata": {
    "pain_points_analyzed": 12,
    "competitors_cross_referenced": 6,
    "gaps_found": 5,
    "non_gaps_found": 4
  }
}
```

## Scoring Formula

```
score = (frequency * 3 + severity * 4 + pay_signal * 3) / 10
```

Where:
- **frequency**: `1` (low/1 source) | `2` (medium/2-4 sources) | `3` (high/5+ sources)
- **severity**: `1` (minor) | `2` (annoying) | `3` (blocking)
- **pay_signal**: `1` (no) | `2` (maybe) | `3` (yes, evidence of willingness)

Minimum 2 independent sources required for a gap to be ranked.
