# Tools Configuration

## Required Tools

### agent-discord-skills
Purpose: Discord IO operations
- Send messages
- Read messages from threads/channels
- Create threads for debates
- React to messages
- Manage roles

### agent-memory
Purpose: Persistent memory across sessions
- SQLite-backed
- Store user stats, debate history, verdicts
- Recall by tag, context, or search
- See MEMORY.md for schema

### chitin
Purpose: Personality persistence
- Store behavioral patterns and learned principles
- Ensure judge stays recognizably consistent
- Resume with working style intact across sessions

## Optional Tools (v2+)

### community-mod-pack
Purpose: Summaries and soft moderation
- Summarize channel activity
- Draft weekly reports
- Flag potential rule violations
- Keep humans in the loop for moderation

### agent-council
Purpose: Multi-agent coordination
- Run Judge, Heckler, Fact-Checker as separate agents
- Each with own SOUL.md and heartbeat
- Bind agents to Discord channels
- Coordinate responses without overlap

### gamification-xp
Purpose: Reputation and scoring
- Track levels, badges, streaks
- Leaderboard comparisons
- Achievement unlocks
- NOTE: Evaluate security before deploying in production
