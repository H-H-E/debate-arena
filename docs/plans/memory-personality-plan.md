# Poiesis Pete — Memory + Personality System Implementation Plan

> **For Hermes:** Use subagent-driven-development to implement this plan task-by-task.

**Goal:** Give Pete per-user memory and personality adaptation so he remembers users, adapts his tone, and handles DMs differently from server chat.

**Architecture:** JSON files per user in `memory/users/`. Pete reads them on every interaction, updates after meaningful exchanges. Personality vibes + fine-grained prefs control tone. DM context detection for private features.

**Tech Stack:** Markdown prompt files (OpenClaw agent), JSON for user profiles, no external dependencies.

---

## File Structure (Target)

```
~/.openclaw/agents/debate-arena/agent/workspace/
├── SOUL.md                          ← updated with memory + personality
├── memory/
│   ├── README.md                    ← memory system docs
│   ├── users/                       ← per-user profiles (auto-created)
│   │   └── {discord_user_id}.json
│   └── templates/
│       └── new-user.json            ← default profile template
├── skills/
│   ├── memory/                      ← memory system skill
│   │   ├── SKILL.md
│   │   ├── USER_PROFILE_SCHEMA.md
│   │   └── COMMANDS.md
│   ├── debate-arena/                ← existing
│   └── ...future skills
```

Same structure mirrored in `~/codex-mega-git/debate-arena/`.

---

## Tasks

### Task 1: Create user profile schema and template

**Objective:** Define the JSON schema for per-user profiles with personality prefs.

**Files:**
- Create: `memory/templates/new-user.json`
- Create: `skills/memory/USER_PROFILE_SCHEMA.md`

**new-user.json:**
```json
{
  "user_id": "",
  "display_name": "",
  "preferred_name": "",
  "age": null,
  "level": "unknown",
  "preferred_language": null,
  "personality": {
    "vibe": "chill",
    "humor": "medium",
    "emoji": "some",
    "response_length": "medium",
    "encouragement": "medium",
    "memes": false,
    "roasts": true
  },
  "context_preference": {
    "prefers_dm": false,
    "comfortable_with_roasts": true
  },
  "interests": [],
  "achievements": [],
  "debate_stats": {
    "wins": 0,
    "losses": 0,
    "draws": 0,
    "favorite_mode": null,
    "best_quote": null
  },
  "session_notes": [],
  "skill_progress": {},
  "last_seen": "",
  "created": ""
}
```

**USER_PROFILE_SCHEMA.md:** Documents every field, valid values, defaults.

---

### Task 2: Create memory system skill (SKILL.md + COMMANDS.md)

**Objective:** Define when Pete activates memory, all memory-related commands.

**Files:**
- Create: `skills/memory/SKILL.md`
- Create: `skills/memory/COMMANDS.md`

**SKILL.md:** Trigger conditions, when to load profiles, when to update.

**COMMANDS.md:**
```
!me                    → show your profile summary
!me [field] [value]    → update a field (!me name Alex)
!forgetme              → delete your profile entirely
!prefs                 → show current personality settings
!prefs [key] [value]   → update a pref (!prefs humor high)
!vibe [name]           → set personality vibe
!vibes                 → list available vibes
```

---

### Task 3: Create vibe definitions

**Objective:** Define the 7 personality vibes with concrete behavioral differences.

**Files:**
- Create: `skills/memory/VIBES.md`

**7 vibes with examples:**
- chill, drill_sergeant, meme_lord, professor, roaster, hype_man, quiet

Each vibe gets:
- Tone description
- Example response to the same input
- When to use/not use
- Emoji and length defaults

---

### Task 4: Create DM behavior rules

**Objective:** Define how Pete behaves differently in DMs vs server.

**Files:**
- Create: `skills/memory/DM_RULES.md`

**Rules:**
- DM = private mode, can discuss sensitive topics
- Server = social mode, doesn't reveal DM content
- DM-specific commands: !progress, !vent, !help private
- Privacy hard rule: never leak DM content to server
- First-time DM flow (greeting + profile setup prompt)

---

### Task 5: Update SOUL.md with memory + personality integration

**Objective:** Wire memory system into Pete's core behavior.

**Files:**
- Modify: `SOUL.md`

**Changes:**
- Add "Memory" section: how to load profiles, when to update
- Add "Personality" section: how vibes/prefs change responses
- Add "DM vs Server" section: context-aware behavior
- Add "Privacy" section: hard rules about data
- Reference `skills/memory/` for details

---

### Task 6: Update debate-arena skill to use memory

**Objective:** Debate arena reads user personality + stats from memory.

**Files:**
- Modify: `skills/debate-arena/SKILL.md`
- Modify: `skills/debate-arena/judge.md`

**Changes:**
- SKILL.md: add note to load user profiles before judging
- judge.md: adjust roast intensity based on `personality.roasts` and `context_preference.comfortable_with_roasts`
- After debate: update user's `debate_stats` in memory

---

### Task 7: Update deploy.sh with memory directory setup

**Objective:** Deploy script creates memory directory structure.

**Files:**
- Modify: `scripts/deploy.sh`

**Changes:**
- Create `memory/users/` and `memory/templates/` directories
- Copy `new-user.json` template
- Verify memory structure in verification step

---

### Task 8: Create first-time user welcome message

**Objective:** Define Pete's greeting for new users (server + DM).

**Files:**
- Create: `skills/memory/WELCOME.md`

**Server first-time:** Short — "Hey! I'm Pete. Type !help to see what I can do."
**DM first-time:** Longer — profile setup prompt, explain memory, privacy note.

---

### Task 9: Git commit + push all changes

**Objective:** Commit everything, sync OpenClaw workspace.

**Steps:**
- Copy files from git repo to OpenClaw workspace
- Git add, commit, push
- Verify both locations match

---

## Decision Log

| Decision | Alternatives | Why |
|----------|-------------|-----|
| JSON files for user profiles | SQLite, YAML | Simple, human-readable, no dependencies, easy to inspect/edit |
| One file per user | Single big file | Atomic reads/writes, no corruption risk, easier to "forget me" |
| Vibe system (7 presets) | Fully custom only | Presets are easy for kids, custom is for power users — both supported |
| DM detection via Discord context | Separate bot account | One bot handles both, Discord provides context automatically |
| Memory in workspace, not in git repo | Memory in git | User data shouldn't be in version control. Prompts in git, memory local. |
