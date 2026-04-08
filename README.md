# Debate Arena

A Discord-based AI debate arena where kids argue, get judged by a sarcastic AI moderator, and build a public reputation.

## Mental Model

```
kid = director
agent = intern with ADHD but infinite stamina
```

Not "chat with AI." A tiny televised court run by an overqualified goblin.

## Core Loop

```
1. Kid gives topic  →  !debate "Is cereal soup?"
2. Sides form       →  !join A / !join B
3. People argue     →  normal chat in thread
4. Judge summoned   →  !judge
5. Verdict lands    →  winner, reasoning, roasts, score
6. Leaderboard      →  public reputation, titles, streaks
```

## Channels

| Channel         | Purpose                          |
|-----------------|----------------------------------|
| #debate-arena   | Start and run debates            |
| #fact-check     | Quick claim verification         |
| #leaderboard    | Wins, losses, streaks, titles    |
| #court-records  | Archive of best debates/verdicts |

## Commands

```
!debate "topic"              Start a new debate
!debate "topic" mode=strict  Start in strict mode
!debate "topic" mode=roast   Start in roast mode
!join A                      Join Side A
!join B                      Join Side B
!judge                       Judge the current debate
!factcheck "claim"           Fact-check a statement
!rematch                     Replay a previous debate
!appeal                      Challenge an old verdict
```

## Debate Modes

### Casual (default)
Weights: 25% clarity, 20% responsiveness, 20% originality, 20% humor, 15% evidence

### Strict
Weights: 30% evidence, 25% logic, 20% rebuttal quality, 15% clarity, 10% style

### Roast
Still picks a real winner, but comedic framing is the point.

### Chaos
Agent injects random constraints mid-debate.

## Architecture

```
agent-discord-skills   → Discord IO (send, read, threads)
agent-memory           → Factual continuity (users, verdicts, history)
chitin                 → Personality persistence (judge stays recognizable)
community-mod-pack     → Summaries, soft moderation, weekly reports
agent-council          → Multi-agent roles (Judge, Heckler, Fact-Checker)
```

## Version Roadmap

### v1
- `!debate`, `!join`, `!judge`, `!factcheck`
- Scoreboard
- One thread per debate

### v2
- Roast mode, strict mode
- Heckler interjections
- Weekly report
- Leaderboard roles

### v3
- Audience voting
- Reaction-based crowd scoring
- Rematches, tournaments
- Theme nights
- Archive summaries

## Repo Structure

```
debate-arena/
├── README.md                  ← You are here
├── SOUL.md                    ← Judge agent soul
├── IDENTITY.md                ← Agent identity
├── AGENTS.md                  ← All agent roles defined
├── TOOLS.md                   ← Tool configuration
├── MEMORY.md                  ← Persistent memory schema
├── prompts/
│   ├── judge.md               ← Judge system prompt
│   ├── judge-strict.md        ← Strict mode prompt
│   ├── judge-roast.md         ← Roast mode prompt
│   ├── judge-chaos.md         ← Chaos mode prompt
│   ├── heckler.md             ← Heckler/commentator prompt
│   ├── factcheck.md           ← Fact-checker prompt
│   ├── debate-formatter.md    ← Format rough ideas into debate structure
│   └── weekly-summary.md      ← Weekly court report prompt
├── skills/
│   ├── judge/                 ← Judge skill
│   ├── heckler/               ← Heckler skill
│   ├── factcheck/             ← Fact-check skill
│   ├── debate-starter/        ← Debate initialization skill
│   └── leaderboard/           ← Scoring and titles skill
├── docs/
│   ├── architecture.md        ← Technical architecture
│   ├── antitoxicity.md        ← Moderation rules
│   └── event-formats.md       ← Weekly event formats
└── scripts/
    └── bootstrap.sh           ← Setup script
```

## Anti-Toxicity

Roast arguments, not bodies.
Roast confidence, not vulnerability.
Roast contradictions, not identity.

The judge can say: "Side A argued like the source was revealed to them in a dream."
The judge should not say: anything about appearance, race, sexuality, disability, mental health, or personal life.

## Setup

See [docs/architecture.md](docs/architecture.md) for deployment instructions.

## Why This Works

Kids don't say "let me use an AI agent."
They say "I want to make something cool."

So the agent hides behind creation, competition, and curiosity.

The deeper point: kids using agents early aren't just learning faster. They're learning:
- how to decompose problems
- how to supervise systems
- how to think in loops instead of steps

Basically: how to think like a CTO at age 12.
