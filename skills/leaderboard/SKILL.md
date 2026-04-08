# Leaderboard Skill

## Trigger
- After every judged debate (auto-update)
- `!leaderboard` command (display)
- `!stats @user` command (individual)
- Weekly summary (scheduled)

## Data Tracked

Per user:
- wins
- losses
- draws
- current_streak
- best_streak
- title
- funniest_lines (top 5)
- total_debates

## Titles

Awarded based on behavior patterns:

| Title              | Criteria                              |
|--------------------|---------------------------------------|
| Newcomer           | Default                               |
| Court Jester       | 5+ funniest line awards               |
| Evidence Goblin    | 5+ wins in strict mode                |
| Certified Yapper   | 20+ total debates                     |
| Cold-Blooded Logician | 10+ win streak                      |
| Debate Demon       | 30+ wins                              |
| Reluctantly Correct| 5+ wins where they were clearly wrong |
| Spin Doctor        | Won 3 debates with weakest position   |
| Cross-Examiner     | 10+ effective rebuttal mentions       |

## Commands

```
!leaderboard             Show top 10 by wins
!leaderboard streaks     Show top 10 by current streak
!leaderboard funny       Show users with most funniest line awards
!stats @user             Show individual stats
```

## Output Format

```
**Leaderboard**
1. @user1 — 15W 3L — 🔥 5 streak — Debate Demon
2. @user2 — 12W 5L — Evidence Goblin
3. @user3 — 10W 7L — Certified Yapper
...
```

## Storage

Backed by agent-memory (SQLite). See MEMORY.md for schema.
