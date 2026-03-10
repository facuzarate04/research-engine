# Argentina Schema

JSON schema for Argentina-specific market analysis.

## File Location

```
~/Research-Vault/data/argentina-<slug>-YYYY-MM-DD.json
```

## Schema

```json
{
  "schema_version": "2.0",
  "type": "argentina",
  "sector": "fintech",
  "slug": "fintech",
  "date": "2026-03-09",
  "confidence": "high | medium | low",
  "regulatory": {
    "risk_level": "low | medium | high",
    "regulations": [
      {
        "name": "Ley de Fintech (Disposicion BCRA)",
        "authority": "BCRA",
        "impact": "high | medium | low",
        "status": "active | proposed | draft",
        "summary": "Requires PSP registration for payment processing",
        "source_url": "https://...",
        "date_checked": "2026-03-09"
      }
    ],
    "key_requirements": [
      "BCRA PSP registration",
      "AFIP tax reporting integration"
    ]
  },
  "local_competitors": [
    {
      "name": "CompanyAR",
      "url": "https://...",
      "focus": "Payment processing for SMBs",
      "size": "50 employees, $2M funding",
      "strengths": ["Local payment methods", "Peso pricing"],
      "weaknesses": ["No multi-currency", "Basic UI"]
    }
  ],
  "mercadolibre": {
    "opportunity_level": "high | medium | low | not_applicable",
    "api_available": true,
    "marketplace_presence": "Strong ML ecosystem for this sector",
    "mercado_pago_relevance": "Critical - 80% of local payments",
    "integration_options": ["ML API", "MP checkout", "ML Envios"]
  },
  "currency_pricing": {
    "local_pricing_model": "Most competitors price in ARS with monthly adjustments",
    "usd_sensitivity": "high | medium | low",
    "usd_detail": "Dollar fluctuations directly impact SaaS affordability",
    "payment_methods": ["Mercado Pago", "bank transfer", "credit card"],
    "inflation_strategy": "Quarterly price adjustments tied to IPC"
  },
  "export_potential": {
    "overall_difficulty": "low | medium | high",
    "can_scale_without_presence": true,
    "markets": [
      {
        "country": "Brazil",
        "fit": "high | medium | low",
        "regulatory_barrier": "high | medium | low",
        "notes": "Requires PIX integration, Portuguese localization"
      },
      {
        "country": "Mexico",
        "fit": "high | medium | low",
        "regulatory_barrier": "high | medium | low",
        "notes": "Similar regulatory environment, SAT integration needed"
      },
      {
        "country": "Colombia",
        "fit": "high | medium | low",
        "regulatory_barrier": "high | medium | low",
        "notes": "Growing fintech adoption, DIAN compliance"
      },
      {
        "country": "Chile",
        "fit": "high | medium | low",
        "regulatory_barrier": "high | medium | low",
        "notes": "Most stable regulatory environment in LATAM"
      }
    ]
  },
  "honest_assessment": "2-3 paragraphs about the real opportunity...",
  "metadata": {
    "searched_languages": ["es", "en"],
    "search_queries_used": [],
    "sources_checked": 25
  }
}
```
