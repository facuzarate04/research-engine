---
name: re-setup
description: Set up your researcher profile with a quick interview. Triggers on /re:setup.
---

# RE Setup Skill

Set up your researcher profile to improve research quality across all skills.

## Trigger

`/re:setup`

## Purpose

Ask the user 3 key questions, save their answers as `~/Research-Vault/context.json`, and inform all future research. If context already exists, show current profile and offer to update it.

## Process

### 1. Check for Existing Context

```bash
cat ~/Research-Vault/context.json 2>/dev/null
```

If context exists, display current profile and ask: "Want to update your profile or start fresh?"

### 2. Ask 3 Questions

Use `AskUserQuestion` for each question. Ask them **one at a time**, not all at once.

**Question 1: What kind of business are you exploring?**

Options to suggest (but accept free-form answers):
- SaaS product
- Marketplace / platform
- Service / agency
- Not sure yet, just researching

**Question 2: What's your situation?**

Options to suggest:
- Solo developer / founder
- Small team (2-5 people)
- Company / established business
- Just researching for fun / learning

**Question 3: Where do you want to operate?**

Options to suggest:
- Argentina
- Latin America (LATAM)
- Global / doesn't matter
- Specific country: ___

### 3. Infer Additional Context

From the answers, infer (don't ask):

- `technical_background`: If they said "developer" or "solo dev", set to `true`. Otherwise `false`.
- `budget`: If solo/small team → `bootstrap`. If company → `small_investment` or `funded`. If just researching → `not_relevant`.
- `default_language_search`: If Argentina/LATAM → `["en", "es"]`. Otherwise `["en"]`.

### 4. Optional: Free-Form Notes

After the 3 questions, ask ONE optional follow-up:

"Anything else you want me to know? For example: industries you've already explored, things you want to avoid, specific constraints. (Press enter to skip)"

Save their response in the `notes` field.

### 5. Write Context JSON

```bash
mkdir -p ~/Research-Vault/data
```

Write to `~/Research-Vault/context.json` following the context schema.

### 6. Confirm

```markdown
## Profile Saved

**Business type**: <type>
**Team**: <team>
**Geography**: <geography>
**Search languages**: <languages>

Your profile is saved at `~/Research-Vault/context.json`. All research commands will use this context automatically.

To update: `/re:setup`
To start researching: `/re:research "<topic>"`
```

## Important

- Keep it to 3 questions + 1 optional. Do NOT add more questions.
- Accept free-form answers — don't force the user into categories
- Infer what you can from the answers instead of asking more
- If the user says "skip" or gives a minimal answer, respect that and use sensible defaults
- The context file should be human-readable — the user might edit it manually
