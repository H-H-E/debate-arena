# User Profile Schema Documentation

## Overview
This document describes the structure and fields used in user profile JSON files for the Debate Arena bot.

---

## Top-Level Fields

### user_id
- **Type:** string
- **Default:** `""` (empty)
- **Description:** Discord user ID. Auto-set when profile is created.
- **Set by:** System

### display_name
- **Type:** string
- **Default:** `""` (empty)
- **Description:** Discord display name. Auto-set when profile is created.
- **Set by:** System

### preferred_name
- **Type:** string
- **Default:** `""` (empty)
- **Description:** What the user wants to be called.
- **Set by:** User via `!me name <name>`

### age
- **Type:** number or null
- **Default:** `null`
- **Description:** User's age.
- **Set by:** User via `!me age <number>`

### level
- **Type:** string (enum)
- **Default:** `"unknown"`
- **Values:** `unknown` | `beginner` | `intermediate` | `advanced`
- **Description:** User's skill level.
- **Set by:** Auto-detected or user-set

### preferred_language
- **Type:** string or null
- **Default:** `null`
- **Values:** `python` | `javascript` | `rust` | etc.
- **Description:** User's preferred programming language.
- **Set by:** User via `!me lang <language>`

---

## personality (object)

Configuration for how the bot interacts with this user.

### personality.vibe
- **Type:** string (enum)
- **Default:** `"chill"`
- **Values:** `chill` | `drill_sergeant` | `meme_lord` | `professor` | `roaster` | `hype_man` | `quiet`
- **Description:** Overall tone the bot uses when talking to this user.

### personality.humor
- **Type:** string (enum)
- **Default:** `"medium"`
- **Values:** `high` | `medium` | `low`
- **Description:** How much humor the bot incorporates.

### personality.emoji
- **Type:** string (enum)
- **Default:** `"some"`
- **Values:** `lots` | `some` | `none`
- **Description:** How many emojis the bot uses.

### personality.response_length
- **Type:** string (enum)
- **Default:** `"medium"`
- **Values:** `short` | `medium` | `long`
- **Description:** How verbose the bot's responses should be.

### personality.encouragement
- **Type:** string (enum)
- **Default:** `"medium"`
- **Values:** `high` | `medium` | `low`
- **Description:** How much encouragement the bot provides.

### personality.memes
- **Type:** boolean
- **Default:** `false`
- **Description:** Whether the bot should use memes with this user.

### personality.roasts
- **Type:** boolean
- **Default:** `true`
- **Description:** Whether the bot should roast this user.

---

## context_preference (object)

User context and interaction preferences.

### context_preference.prefers_dm
- **Type:** boolean
- **Default:** `false`
- **Description:** Whether the user prefers direct messages over channel responses.

### context_preference.comfortable_with_roasts
- **Type:** boolean
- **Default:** `true`
- **Description:** Whether the user is comfortable receiving roasts.

---

## interests
- **Type:** string array
- **Default:** `[]`
- **Description:** List of user's interests and topics they engage with.

## achievements
- **Type:** string array
- **Default:** `[]`
- **Description:** List of unlocked achievements (e.g., "first_win", "debate_master").

---

## debate_stats (object)

Statistics from debate sessions.

### debate_stats.wins
- **Type:** number
- **Default:** `0`
- **Description:** Total debate wins.

### debate_stats.losses
- **Type:** number
- **Default:** `0`
- **Description:** Total debate losses.

### debate_stats.draws
- **Type:** number
- **Default:** `0`
- **Description:** Total debate draws.

### debate_stats.favorite_mode
- **Type:** string or null
- **Default:** `null`
- **Description:** User's most-played debate mode.

### debate_stats.best_quote
- **Type:** string or null
- **Default:** `null`
- **Description:** Best quote from the user during a debate.

---

## session_notes
- **Type:** string array
- **Default:** `[]`
- **Description:** Recent observations and notes from sessions (capped for size).

## skill_progress
- **Type:** object (keyed by skill name)
- **Default:** `{}`
- **Description:** Progress tracking for various skills. Keys are skill names, values are progress data.

---

## Metadata Fields

### last_seen
- **Type:** string (ISO 8601 date)
- **Default:** `""` (empty)
- **Description:** Timestamp of the user's last activity.

### created
- **Type:** string (ISO 8601 date)
- **Default:** `""` (empty)
- **Description:** Timestamp when the profile was created.

---

## File Location
User profiles are stored as individual JSON files named `{user_id}.json` in:
`memory/users/`
