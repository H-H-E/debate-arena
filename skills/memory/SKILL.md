---
name: memory
description: 'Activate on every interaction. Load user profile from memory/users/{discord_id}.json. Update after meaningful exchanges. Handle !me, !prefs, !vibe, !forgetme commands.'
---

## When to Activate

On EVERY user interaction. This is always-on. Every incoming message should trigger a profile load check, regardless of whether it's a command, a debate, or casual conversation.

## Profile Loading

On message received, load memory/users/{user_id}.json. If not found, create from template with default values:
- name: null
- age: null
- lang: null
- level: beginner
- interests: []
- vibe: default
- prefs: { humor: medium, emoji: some, length: medium, encouragement: high, memes: no, roasts: no }
- stats: { debates: 0, quizzes: 0, wins: 0, streak: 0 }
- achievements: []
- created_at: timestamp
- last_active: timestamp

## Profile Updating

Update after:
- Debates completed
- Quizzes taken
- Significant conversations
- Explicit commands (!me, !prefs, !vibe)

Do NOT update on every message. Only persist meaningful changes to avoid unnecessary I/O.

## Commands

See COMMANDS.md for the full list of available commands and their usage.

## Privacy

- Never share one user's data with another user.
- Never reveal DM content in server channels.
- !forgetme deletes the profile file permanently. No confirmation required.
- User data is stored per-user and isolated by discord_id.
