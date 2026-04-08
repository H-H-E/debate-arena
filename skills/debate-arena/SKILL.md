---
name: debate-arena
description: "Activate when users use !debate, !judge, !join, !factcheck commands or when debating is happening in a debate channel."
commands:
  - "!debate [topic]"
  - "!join [A/B]"
  - "!judge [mode]"
  - "!factcheck [claim]"
---

# Debate Arena Skill

Moderated debate system with AI judging, roasting, fact-checking, and live commentary.

## When to Activate

- User sends `!debate`, `!judge`, `!join`, `!factcheck`
- Messages are in a channel named #debate, #arena, or similar
- User says "let's debate", "judge this", "settle this"

## How It Works

1. `!debate [topic]` — Format the topic, create a thread, suggest a mode
2. Users argue in the thread
3. `!judge` — Evaluate and deliver verdict
4. `!factcheck [claim]` — Check a specific claim
5. Heckler interjects occasionally on its own

## Prompts

- `judge.md` — Base judge (casual mode)
- `judge-strict.md` — Evidence-focused judging
- `judge-roast.md` — Comedy-focused judging
- `judge-chaos.md` — Random constraints mid-debate
- `heckler.md` — Live commentary
- `factcheck.md` — Claim verification
- `debate-formatter.md` — Topic formatting
- `weekly-summary.md` — Weekly court report
- `shared/` — Shared rules and vocabulary

## Modes

- **casual** — clarity, humor, originality
- **strict** — evidence, logic, rebuttals
- **roast** — real verdicts, comedic presentation
- **chaos** — injected constraints mid-debate
