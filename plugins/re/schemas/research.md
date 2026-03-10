# Research Schema

JSON schema for research findings (pain points, complaints, user feedback).

## File Location

```
~/Research-Vault/data/research-<slug>-YYYY-MM-DD.json
```

## Schema

```json
{
  "schema_version": "2.0",
  "type": "research",
  "topic": "inventory management for SMBs",
  "slug": "inventory-management-smbs",
  "date": "2026-03-09",
  "confidence": "high | medium | low",
  "sources_searched": 15,
  "platforms_searched": ["reddit", "hn", "g2", "capterra", "trustpilot", "web"],
  "pain_points": [
    {
      "id": "pp-001",
      "title": "No real-time sync across warehouses",
      "severity": "blocking | annoying | minor",
      "confidence": "high | medium | low",
      "frequency": 8,
      "quotes": [
        {
          "text": "I hate that it takes 24h to sync between locations",
          "source_url": "https://reddit.com/r/...",
          "source_platform": "reddit",
          "date": "2026-01"
        }
      ],
      "tags": ["sync", "multi-location", "real-time"]
    }
  ],
  "market_signals": [
    {
      "signal": "Search interest for 'real-time inventory' up 40% YoY",
      "source_url": "https://...",
      "type": "trend | demand | sentiment | funding"
    }
  ],
  "data_gaps": [
    "No Trustpilot data found for this niche",
    "Limited Spanish-language sources"
  ],
  "metadata": {
    "researcher_agents": ["reddit", "reviews", "hn", "web"],
    "total_tool_calls": 24,
    "search_queries_used": [
      "site:reddit.com inventory management complaints",
      "site:g2.com inventory software reviews negative"
    ]
  }
}
```

## Field Reference

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `schema_version` | string | yes | Always "2.0" |
| `type` | string | yes | Always "research" |
| `topic` | string | yes | Research topic as provided by user |
| `slug` | string | yes | URL-safe topic slug |
| `date` | string | yes | ISO 8601 date |
| `confidence` | string | yes | Overall confidence level |
| `sources_searched` | integer | yes | Total sources checked |
| `platforms_searched` | array | yes | Platform identifiers |
| `pain_points` | array | yes | List of pain point objects |
| `pain_points[].id` | string | yes | Unique ID within this research |
| `pain_points[].title` | string | yes | Short description |
| `pain_points[].severity` | string | yes | Impact level |
| `pain_points[].confidence` | string | yes | Evidence confidence |
| `pain_points[].frequency` | integer | yes | Independent source count |
| `pain_points[].quotes` | array | yes | Direct user quotes with sources |
| `pain_points[].tags` | array | yes | Categorization tags |
| `market_signals` | array | yes | Market trend indicators |
| `data_gaps` | array | yes | What couldn't be found |
| `metadata` | object | yes | Research session metadata |
