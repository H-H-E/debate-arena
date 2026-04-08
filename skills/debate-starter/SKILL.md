# Debate Starter Skill

## Trigger
User sends `!debate "topic"` or `!debate "topic" mode=strict|roast|chaos`

## Steps

1. Parse the topic from the command
2. Parse the mode (default: casual)
3. Load debate-formatter.md prompt
4. Feed raw topic to formatter
5. Create a new thread in #debate-arena
6. Post formatted debate to thread:
   ```
   **Topic:** [formatted topic]
   **Side A:** [position]
   **Side B:** [position]
   **Mode:** [mode]
   **Rules:** [rules]
   **Debate ID:** [generated id]
   
   React with 🅰️ to join Side A, 🅱️ to join Side B.
   Call !judge when ready.
   ```
7. Initialize debate state in memory
8. Start collecting messages in thread

## State Initialization

```json
{
  "debate_id": "uuid",
  "topic": "formatted topic",
  "mode": "casual",
  "side_a": [],
  "side_b": [],
  "messages": [],
  "status": "open",
  "created_at": "timestamp",
  "thread_id": "discord_thread_id"
}
```

## Join Mechanics

Users can join via:
- `!join A` or `!join B` in the thread
- React with emoji (🅰️ / 🅱️)

Both methods update the debate state.

## Rules Enforcement

- Max 3 open debates at a time
- User can only be in one debate at a time
- Debate auto-closes after 30 minutes of inactivity (with warning at 20 min)
