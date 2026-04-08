# Poiesis Pete 🦞

A modular Discord community bot for Poiesis Education. Adapts to each user's personality, age, and learning style.

## Features

**Debate Arena** — AI-moderated debates with judging, roasting, fact-checking, and chaos mode.

**Per-User Memory** — Pete remembers your name, preferences, skill level, and adapts his tone.

**7 Personality Vibes** — chill, drill sergeant, meme lord, professor, roaster, hype man, quiet.

**DM Support** — Private conversations, personal progress tracking, safe space to ask questions.

## Commands

| Command | What it does |
|---------|-------------|
| !debate [topic] | Start a debate |
| !judge [mode] | Judge a debate (casual/strict/roast/chaos) |
| !factcheck [claim] | Check a claim |
| !me | View your profile |
| !prefs | View/set personality preferences |
| !vibe [name] | Set your personality vibe |
| !vibes | List available vibes |
| !forgetme | Delete your profile |
| !help | Show all commands |

## Deploy

1. Create a Discord bot at discord.com/developers
2. Clone this repo on your server or phone (AndClaw)
3. Run:

export DISCORD_BOT_TOKEN='your_token'
bash scripts/deploy.sh
openclaw gateway start

## Architecture

OpenClaw agent with modular skills. Each skill is a folder in skills/ with a SKILL.md.

skills/
├── debate-arena/     AI judging, roasting, fact-checking
└── memory/           Per-user profiles, personality vibes, DM behavior

## Adding Skills

mkdir skills/my-skill
echo '---
name: my-skill
description: What this does
---

# My Skill

Content here.' > skills/my-skill/SKILL.md

## License

MIT