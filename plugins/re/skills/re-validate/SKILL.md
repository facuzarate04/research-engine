---
name: re-validate
description: Validate a startup idea - check demand, alternatives, and barriers. Triggers on /re:validate.
---

# RE Validate Skill

Validate a startup idea against real market evidence.

## Trigger

`/re:validate <idea description>`

Examples:
- `/re:validate "AI-powered inventory forecasting for SMBs in Argentina"`
- `/re:validate "marketplace for freelance accountants"`
- `/re:validate "automated compliance reporting for Argentine startups"`

## Purpose

Take a specific startup idea and run it through a validation framework. Check for existing solutions, estimate demand, identify barriers, and produce an honest assessment. Reads prior research from vault when available. Outputs structured JSON + markdown summary.

## Process

### 1. Parse the Idea

Extract from the idea description:
- **What**: The core product/service
- **Who**: Target customer
- **Where**: Geographic focus (if specified)
- **How**: Delivery method (SaaS, marketplace, service, etc.)

If the idea is vague, ask the user to clarify using `AskUserQuestion`.

Generate a URL-safe slug.

### 2. Load Researcher Context

```bash
cat ~/Research-Vault/context.json 2>/dev/null
```

If context exists, use it silently:
- Adjust barrier assessment based on `profile.team` (solo = feasibility matters more)
- Adjust revenue expectations based on `profile.budget` (bootstrap = favor low-capital ideas)
- If `geography` is set, factor in geographic-specific barriers
- Reference `preferences.industries_explored` to connect to prior research

### 3. Check Vault for Prior Research

```bash
ls ~/Research-Vault/data/*.json 2>/dev/null
```

Look for any related research, competitor, or gap analysis data. If found, read it — this significantly improves validation quality.

### 4. Launch Parallel Research Agents

Scale based on available prior data:

- **Prior vault data exists**: Launch **1 agent** focused on demand/failures only (competitors already known). Target: ~10-15 tool calls.
- **No prior data**: Launch **2 agents** in parallel. Target: ~20-30 tool calls total.

Each agent should make **8-12 tool calls max**.

Launch agents in parallel using the `Agent` tool — all in a SINGLE message:

**Agent 1: Competitors & Alternatives** (subagent_type: general-purpose, model: sonnet)
- `"<core concept>" software OR platform OR tool`
- `"<core concept>" startup OR "Series A" OR funded`
- `"<core concept>" open source OR free alternative`
- `site:producthunt.com "<core concept>"`
- Write to `/tmp/re-research/<slug>/competitors.json`

**Agent 2: Demand & Failures** (subagent_type: general-purpose, model: sonnet)
- `"<core concept>" shut down OR failed OR pivoted`
- `"<core concept>" "looking for" OR "need a" OR "recommend"`
- `<keywords> Google Trends`
- `<target customer> "how do you" OR "what do you use for" <problem>`
- Write to `/tmp/re-research/<slug>/demand.json`

### 5. Build Validation JSON

After agents return, read partial results and prior vault data. Build the validation JSON:

1. Parse competitor results into `existing_solutions` array
2. Parse demand results into `demand_evidence` and `failed_attempts`
3. Assess barriers based on findings
4. Calculate scorecard:
   - `demand_signal`: /10 based on search trends, active demand, workarounds
   - `competition`: /10 (higher = less competition = better)
   - `barriers_to_entry`: /10 (higher = lower barriers = better)
   - `feasibility`: /10 for solo/small team
   - `revenue_potential`: /10 based on pricing signals and market size
   - `overall`: weighted average
5. Evaluate kill criteria (boolean flags)
6. Determine assessment: `promising`, `needs_work`, `high_risk`, `likely_dead`
7. Write honest_take (2-3 paragraphs)

### 6. Write Final JSON to Vault

```
~/Research-Vault/data/validate-<slug>-YYYY-MM-DD.json
```

Follow the validate schema. Reference any prior research files in `metadata.prior_research_used`.

### 7. Present Markdown Summary to User

```markdown
## Validation: <idea>

**Date**: YYYY-MM-DD
**Overall Assessment**: PROMISING / NEEDS WORK / HIGH RISK / LIKELY DEAD
**Data file**: `~/Research-Vault/data/validate-<slug>-YYYY-MM-DD.json`

### Scorecard

| Dimension | Score | Evidence |
|-----------|-------|----------|
| Demand Signal | X/10 | <brief evidence> |
| Competition | X/10 | <brief evidence> |
| Barriers to Entry | X/10 | <brief evidence> |
| Feasibility (solo/small team) | X/10 | <brief evidence> |
| Revenue Potential | X/10 | <brief evidence> |
| **Overall** | **X/10** | |

### Existing Solutions

| Solution | How Similar | Pricing | Why It's Not Enough |
|----------|------------|---------|---------------------|
| <Name> | Direct / Partial | $X/mo | <gap> |

### Failed Attempts

- <Company>: Failed because <reason> ([Source](URL))

### Demand Evidence

- **Active demand**: <evidence>
- **Search trends**: <direction>
- **Current workarounds**: <how people solve this>
- **Willingness to pay**: <evidence>

### Barriers Assessment

- **Technical**: LOW / MEDIUM / HIGH — <why>
- **Regulatory**: NONE / LOW / HIGH — <specifics>
- **Network effects**: YES / NO
- **Capital required**: LOW / MEDIUM / HIGH
- **Remote viable**: YES / PARTIALLY / NO
- **Time to first revenue**: <months>

### Honest Take

<2-3 paragraphs>

### Kill Criteria

- [ ] 3+ well-funded competitors already do this
- [ ] No evidence of demand
- [ ] Requires unbootstrappable network effects
- [ ] Regulatory barriers impossible without significant investment
- [ ] Previous failures for reasons that still apply

### Suggested Next Steps

- <Specific validation actions>
- `/re:argentina "<sector>"` if targeting AR market
- `/re:export` to save findings
```

### 8. Cleanup

```bash
rm -rf /tmp/re-research/<slug>/
```

## Important

- The goal is HONEST assessment, not cheerleading
- "LIKELY DEAD" is a valid and valuable conclusion
- Failed attempts by others are CRITICAL data — always search for them
- If demand evidence is thin, the score should reflect that
- "I couldn't find competitors" could mean blue ocean OR no market
- Always check if the problem can be solved with a spreadsheet
- For Argentine ideas, always note peso/inflation dynamics
- Prior vault data significantly improves quality — always check for it
- JSON in vault is the PRIMARY output
