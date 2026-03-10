# Validate Schema

JSON schema for startup idea validation.

## File Location

```
~/Research-Vault/data/validate-<slug>-YYYY-MM-DD.json
```

## Schema

```json
{
  "schema_version": "2.0",
  "type": "validate",
  "idea": "AI-powered inventory forecasting for SMBs in Argentina",
  "slug": "ai-inventory-forecasting-smbs-argentina",
  "date": "2026-03-09",
  "assessment": "promising | needs_work | high_risk | likely_dead",
  "parsed_idea": {
    "what": "AI inventory forecasting tool",
    "who": "SMBs with inventory",
    "where": "Argentina",
    "how": "SaaS"
  },
  "scorecard": {
    "demand_signal": {
      "score": 7,
      "evidence": "Active reddit threads, growing search trends"
    },
    "competition": {
      "score": 6,
      "evidence": "3 funded competitors but none targeting LATAM"
    },
    "barriers_to_entry": {
      "score": 8,
      "evidence": "Standard ML tech, no regulatory barriers"
    },
    "feasibility": {
      "score": 7,
      "evidence": "Can prototype with existing ML libraries"
    },
    "revenue_potential": {
      "score": 6,
      "evidence": "$20-50/mo price point, 10k+ potential SMBs in AR"
    },
    "overall": 6.8
  },
  "existing_solutions": [
    {
      "name": "CompetitorA",
      "url": "https://...",
      "similarity": "direct | partial | adjacent",
      "pricing": "$49/mo",
      "why_not_enough": "No LATAM support, no Spanish UI"
    }
  ],
  "failed_attempts": [
    {
      "name": "FailedCo",
      "url": "https://...",
      "failure_reason": "Ran out of funding before PMF",
      "year": 2023,
      "lessons": "Market wasn't ready, now more demand exists",
      "still_applies": false
    }
  ],
  "demand_evidence": {
    "active_demand": "15+ reddit threads asking for recommendations",
    "search_trends": "up | down | flat",
    "trend_detail": "40% YoY increase in related searches",
    "current_workarounds": "Spreadsheets and manual counting",
    "willingness_to_pay": "Multiple users mention paying $30-50/mo"
  },
  "barriers": {
    "technical": {
      "level": "low | medium | high",
      "detail": "Standard ML stack, no novel tech needed"
    },
    "regulatory": {
      "level": "none | low | high",
      "detail": "No specific regulations for inventory software"
    },
    "network_effects": {
      "required": false,
      "detail": "Single-player tool, no network needed"
    },
    "capital": {
      "level": "low | medium | high",
      "detail": "Can bootstrap with cloud credits"
    },
    "remote_viable": true,
    "time_to_first_revenue_months": 4
  },
  "kill_criteria": {
    "too_many_funded_competitors": false,
    "no_demand_evidence": false,
    "requires_unbootstrappable_network": false,
    "regulatory_impossible": false,
    "previous_failures_still_apply": false
  },
  "honest_take": "2-3 paragraphs of objective analysis...",
  "metadata": {
    "prior_research_used": [
      "research-inventory-management-smbs-2026-03-08.json"
    ],
    "search_queries_used": [],
    "sources_checked": 20
  }
}
```
