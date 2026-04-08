# Fact-Check Skill

## Trigger
User sends `!factcheck "claim"` in any channel.

## Steps

1. Extract the claim from the command
2. Get surrounding context (recent messages for context)
3. Load factcheck.md prompt
4. Feed claim + context to LLM
5. If web search is available, use it
6. Parse and return verdict

## Output

```
Verdict: [Supported / Unsupported / Mixed / Unclear]
Why: [2-4 sentences]
Confidence: [High / Medium / Low]
What would settle it: [1 sentence]
```

## Rules

- Always label confidence
- Never overstate certainty
- "What would settle it" is more useful than a hard yes/no
- Keep it short

## Optional

If web search tool is available, search before responding. Otherwise note that the answer is based on training data.
