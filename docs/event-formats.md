# Event Formats

Weekly rituals keep the arena alive. Without structure, it becomes a novelty command people forget.

## Debate Night

Frequency: Weekly
Format: One official topic, timed rounds, AI judge at end

Flow:
1. Topic announced (can be voted on or chosen by staff)
2. Sides form (10 minutes)
3. Arguments (20-30 minutes)
4. !judge called
5. Verdict + scores updated
6. Funniest moment highlighted

## Hot Take Court

Frequency: Weekly or biweekly
Format: Users submit dumb opinions. AI selects three for trial.

Flow:
1. Users submit takes with !takethis "opinion"
2. AI selects the three spiciest
3. Each take gets a mini-debate (5 min each)
4. Quick verdicts
5. "Most cursed take" award

## Receipts Night

Frequency: Monthly
Format: Strict mode only. Every factual claim needs evidence.

Flow:
1. Debate topic chosen (something factual)
2. Strict mode enforced
3. !factcheck available for every claim
4. Heaviest penalties for unsourced claims
5. "Best evidence drop" award

## Reverse Court

Frequency: Biweekly
Format: Users must argue the side they disagree with.

Flow:
1. Topic chosen (something with clear sides)
2. Sides assigned randomly or opposite to user's known position
3. Judge evaluates argument quality on the assigned side
4. Tests empathy and rhetorical skill
5. "Best devil's advocate" award

## Appeals Court

Frequency: Monthly
Format: Bring back an old judged debate and try to overturn the ruling.

Flow:
1. User picks a past debate with !appeal [debate-id]
2. New arguments for the losing side
3. Judge re-evaluates with access to original verdict
4. Can overturn, uphold, or modify
5. Creates continuity and lets the bot reference its own prior verdicts

## Theme Nights

Frequency: Monthly
Format: All debates on a single theme

Examples:
- Science Night (physics, biology, space)
- Pop Culture Night (movies, games, music)
- Philosophy Night (trolley problems, ethics)
- Unhinged Night (pure chaos, no rules)

## Implementation Notes

- Don't run more than 2 events per week at first
- Rotate formats so nothing gets stale
- Keep a calendar pinned in #debate-arena
- Let users vote on next week's format occasionally
- The Judge should reference past events to build continuity
