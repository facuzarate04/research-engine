# Competitors Schema

JSON schema for competitor landscape analysis.

## File Location

```
~/Research-Vault/data/competitors-<slug>-YYYY-MM-DD.json
```

## Schema

```json
{
  "schema_version": "2.0",
  "type": "competitors",
  "niche": "inventory management SaaS",
  "slug": "inventory-management-saas",
  "date": "2026-03-09",
  "confidence": "high | medium | low",
  "total_found": 12,
  "analyzed_in_depth": 6,
  "competitors": [
    {
      "id": "comp-001",
      "name": "CompanyName",
      "url": "https://company.com",
      "description": "One-line description of what they do",
      "target_market": "smb | mid-market | enterprise | consumer",
      "founded_year": 2019,
      "funding": "$5M Series A",
      "pricing": {
        "has_free_tier": true,
        "plans": [
          {
            "name": "Free",
            "price_monthly": 0,
            "price_annual_monthly": 0,
            "key_limits": "100 items, 1 user",
            "notable": null
          },
          {
            "name": "Pro",
            "price_monthly": 29,
            "price_annual_monthly": 24,
            "key_limits": "10k items, 5 users",
            "notable": "Most popular"
          }
        ],
        "pricing_model": "per-seat | flat | usage-based | hybrid",
        "last_checked": "2026-03-09"
      },
      "features": {
        "core": ["Real-time sync", "Barcode scanning", "Reports"],
        "notable_missing": ["Multi-warehouse", "API access"],
        "integrations": ["Shopify", "QuickBooks"]
      },
      "reviews": {
        "g2_rating": 4.2,
        "g2_reviews": 150,
        "capterra_rating": 4.0,
        "capterra_reviews": 89,
        "top_complaints": [
          "Slow customer support",
          "No multi-warehouse support",
          "Expensive for small teams"
        ],
        "top_praises": [
          "Easy to set up",
          "Good UI",
          "Reliable barcode scanning"
        ]
      },
      "strengths": ["Easy onboarding", "Strong integrations"],
      "weaknesses": ["No real-time sync", "Poor multi-location support"]
    }
  ],
  "market_observations": {
    "pricing_trends": "Most charge $20-50/mo for SMB tier",
    "feature_gaps": "No one does real-time multi-warehouse well",
    "underserved_segments": "Micro-businesses with <$10/mo budget",
    "consolidation": "Market is fragmented, no clear leader for SMBs"
  },
  "metadata": {
    "search_queries_used": [],
    "pages_scraped": 18,
    "blocked_pages": ["https://example.com/pricing"]
  }
}
```

## Field Reference

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `schema_version` | string | yes | Always "2.0" |
| `type` | string | yes | Always "competitors" |
| `niche` | string | yes | Market niche as provided by user |
| `slug` | string | yes | URL-safe niche slug |
| `date` | string | yes | ISO 8601 date |
| `competitors` | array | yes | List of competitor objects |
| `competitors[].pricing` | object | yes | Pricing details (null if hidden) |
| `competitors[].reviews` | object | yes | Review aggregation (null fields if unavailable) |
| `market_observations` | object | yes | Cross-competitor analysis |
| `metadata` | object | yes | Session metadata |
