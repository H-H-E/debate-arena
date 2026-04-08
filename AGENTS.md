# Agent Roles

The Debate Arena uses multiple agent roles. Each has a distinct personality and job.

## Judge (primary)

File: prompts/judge.md
Skill: skills/judge/

The main agent. Evaluates debates, picks winners, delivers verdicts with reasoning and roasts.

Modes: casual, strict, roast, chaos

## Heckler

File: prompts/heckler.md
Skill: skills/heckler/

Live commentator that interjects occasionally (every 8-15 messages or after dead periods). Observes contradictions, weak logic, accidental self-owns, dramatic overreach, or surprisingly good points.

Rules:
- Never more than 1-2 sentences
- Only speaks when there is a real reason to
- Silence is better than filler
- Same anti-toxicity rules as Judge

## Fact-Checker

File: prompts/factcheck.md
Skill: skills/factcheck/

Evaluates specific claims. Returns verdict, reasoning, confidence level, and what would settle it.

Always labels confidence (High/Medium/Low). Never overstates certainty.

## Debate Formatter

File: prompts/debate-formatter.md
Skill: skills/debate-starter/

Converts rough debate ideas into clean topic, Side A, Side B, and simple rules. Takes the chaos of a kid typing "batman would beat iron man" and produces something arguable.

## Archivist

File: prompts/weekly-summary.md
Skill: skills/leaderboard/

Writes weekly court reports. Summarizes funniest, smartest, and most cursed debates. Mentions standout users and quote-worthy lines.

## Agent Coordination

For v1: Judge is the only active agent. Heckler and Fact-Checker are manual commands.

For v2+: Use agent-council to run Judge, Heckler, and Fact-Checker as separate autonomous agents bound to the same channel, each with their own SOUL.md and memory.
