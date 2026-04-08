# Architecture

## Overview

Poiesis Pete is a Discord-based AI community bot. Kids argue, an AI judge evaluates, and a public leaderboard tracks reputation.

## Component Stack

```
Discord Server
├── agent-discord-skills (IO layer)
├── agent-memory (persistence)
├── chitin (personality)
├── LLM (judgment + wit)
└── Prompt templates (behavior)
```

## Data Flow

```
1. User sends !debate "topic"
2. Bot calls debate-formatter prompt → clean topic + sides
3. Bot creates thread, posts formatted debate
4. Users argue in thread (messages collected)
5. User sends !judge
6. Bot feeds structured data to judge prompt:
   - topic
   - mode
   - side A members
   - side B members
   - timestamped messages
   - audience reactions
7. LLM returns verdict
8. Bot posts verdict to thread
9. Bot updates memory (user stats, debate record)
10. Bot updates leaderboard
```

## Deployment Options

### Option A: Local Machine (simplest)
Run OpenClaw locally. Clone this repo as the workspace.
```
git clone <repo> ~/.openclaw/workspaces/PoiesisPetecord
openclaw start
```

### Option B: VPS (always-on)
Deploy to a VPS for 24/7 availability.
```
# On VPS
git clone <repo> /opt/PoiesisPetecord
# Set up as systemd service or tmux session
```

### Option C: Replit (easiest for prototyping)
Import repo to Replit. Run with built-in hosting.

## Bot Command Wiring

Each command maps to a prompt + tool chain:

| Command      | Prompt                  | Tools                          |
|-------------|-------------------------|--------------------------------|
| !debate     | debate-formatter.md     | discord (create thread)        |
| !join       | (state only)            | memory (update debate state)   |
| !judge      | judge.md (+ mode)       | discord (read thread) + LLM    |
| !factcheck  | factcheck.md            | discord + optional web search  |
| !rematch    | judge.md + memory       | memory (recall prior debate)   |
| !weekly     | weekly-summary.md       | memory (aggregate stats)       |

## Input Validation

When judging, do NOT just dump raw chat. Structure the input:

```
Debate topic: {topic}
Mode: {mode}
Side A: {names}
Side B: {names}
Messages:
  [timestamp] [user] [side]: {message}
  ...
Audience reactions: {summary}
```

Set a message cap. Summarize older messages if debates run long.

## Scaling Considerations

- One thread per debate prevents chat soup
- Message cap per judging context prevents token bloat
- Summarize long debates rather than passing all raw text
- Memory is SQLite-backed, scales fine for a Discord server
- Multi-agent (Judge + Heckler) only after single-agent works
