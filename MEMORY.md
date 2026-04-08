# Memory Schema

The Debate Arena uses persistent memory to track:

## Per-User Memory

```
users/{user_id}/
├── wins: 0
├── losses: 0
├── draws: 0
├── streak: 0
├── best_streak: 0
├── title: "Newcomer"
├── funniest_lines: []
├── notable_debates: []
├── argument_style: "unknown"  // observed over time
└── last_active: timestamp
```

## Per-Debate Memory

```
debates/{debate_id}/
├── topic: string
├── mode: casual|strict|roast|chaos
├── side_a: [user_ids]
├── side_b: [user_ids]
├── messages: [{user, side, content, timestamp}]
├── verdict: {winner, reasoning, roasts, best_line}
├── status: open|judged|appealed
└── created_at: timestamp
```

## Global Memory

```
global/
├── total_debates: 0
├── most_active_user: user_id
├── funniest_verdicts: []
├── running_jokes: []
├── notable_patterns: {}  // e.g., "user_X always argues with fake stats"
└── weekly_stats: []
```

## Memory Rules

1. Store argument patterns (not to roast, but to reference continuity)
2. Store memorable quotes for weekly reports
3. Store verdict history for appeals and rematches
4. Do NOT store personal information beyond Discord username
5. Do NOT store messages outside debate threads
6. Keep memory compact — summarize rather than dump raw data
