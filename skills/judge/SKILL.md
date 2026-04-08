# Judge Skill

## Trigger
User sends `!judge` in a debate thread.

## Steps

1. Check if a debate is active in this thread
2. Read all messages from the debate thread
3. Determine mode (casual/strict/roast/chaos)
4. Structure the input:
   ```
   Debate topic: {topic}
   Mode: {mode}
   Side A: {names}
   Side B: {names}
   Messages:
     [timestamp] [user] [side]: {message}
   ```
5. Load the appropriate judge prompt (judge.md / judge-strict.md / judge-roast.md / judge-chaos.md)
6. Feed structured data to LLM
7. Parse the verdict response
8. Post verdict to thread
9. Update memory (user stats, debate record)
10. Update leaderboard if exists

## Input Validation

- Cap messages at 50 per debate. Summarize older ones if exceeded.
- Only include messages from joined participants
- Skip bot messages and commands

## Output

Verdict with:
- Winner
- Reasoning (2-5 sentences)
- Strongest point from each side
- Biggest weakness from each side
- Roast for each side
- Best line of the debate (optional)
