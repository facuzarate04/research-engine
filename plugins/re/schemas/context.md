# Context Schema

JSON schema for researcher context — persistent user profile that informs all research.

## File Location

```
~/Research-Vault/context.json
```

Single file, updated over time. All skills read this before starting research.

## Schema

```json
{
  "schema_version": "2.0",
  "type": "context",
  "updated_at": "2026-03-09",
  "profile": {
    "business_type": "saas | marketplace | service | agency | undecided",
    "team": "solo | small_team | company | just_researching",
    "geography": "argentina | latam | global | undecided",
    "technical_background": true,
    "budget": "bootstrap | small_investment | funded | not_relevant"
  },
  "preferences": {
    "default_language_search": ["en", "es"],
    "focus_segments": ["smb", "b2b"],
    "avoid_segments": ["enterprise"],
    "industries_explored": ["fintech", "legaltech"],
    "known_competitors": ["CompanyA", "CompanyB"]
  },
  "notes": "Free-form context the user wants agents to know. Example: I already validated legaltech in Argentina and decided against it. Looking for B2B SaaS opportunities that can be bootstrapped."
}
```

## How It's Used

- **Research skill**: Adjusts search queries (adds geography-specific searches, skips known competitors)
- **Competitors skill**: Filters by relevant segments, skips already-explored industries
- **Gaps skill**: Weights gaps by feasibility given user's profile (solo + bootstrap = penalize capital-heavy gaps)
- **Validate skill**: Adjusts barrier assessment (solo developer = technical feasibility matters more)
- **Argentina skill**: Auto-triggered context when geography is "argentina" or "latam"

## Rules

- If `context.json` doesn't exist, skills work normally (no context = no bias)
- Context informs but never overrides evidence. A high-demand gap is still high-demand even if outside the user's comfort zone
- Skills should note when findings are outside the user's stated preferences: "Note: this gap requires enterprise sales, which is outside your stated focus on SMB"
