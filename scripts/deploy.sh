#!/bin/bash
set -e

echo "🦞 Poiesis Pete — OpenClaw Discord Deployment"
echo "=============================================="
echo ""

# Step 1: Check for Discord bot token
if [ -z "$DISCORD_BOT_TOKEN" ]; then
    echo "❌ DISCORD_BOT_TOKEN not set."
    echo ""
    echo "Do this first:"
    echo "  1. Go to https://discord.com/developers/applications"
    echo "  2. Click 'New Application' → name it 'Poiesis Pete'"
    echo "  3. Go to 'Bot' section → click 'Add Bot'"
    echo "  4. Enable these Privileged Gateway Intents:"
    echo "     - Message Content Intent"
    echo "     - Server Members Intent"
    echo "     - Presence Intent"
    echo "  5. Click 'Reset Token' → copy the token"
    echo "  6. Go to OAuth2 → URL Generator"
    echo "     - Scopes: bot, applications.commands"
    echo "     - Permissions: Send Messages, Create Public Threads,"
    echo "       Send Messages in Threads, Manage Threads, Read Message History"
    echo "  7. Open the generated URL to invite Pete to your server"
    echo ""
    echo "Then run:"
    echo "  export DISCORD_BOT_TOKEN='your_token_here'"
    echo "  bash $0"
    exit 1
fi

echo "✅ Discord token found"
echo ""

# Step 2: Add Discord channel to OpenClaw
echo "📡 Adding Discord channel..."
openclaw channels add --channel discord --token "$DISCORD_BOT_TOKEN" --name "Poiesis Pete"
echo ""

# Step 3: Create the agent
WORKSPACE="$HOME/.openclaw/agents/PoiesisPetecord/agent/workspace"

echo "🤖 Creating Pete agent..."
openclaw agents add pete \
    --workspace "$WORKSPACE" \
    --non-interactive \
    --json 2>/dev/null || echo "(agent may already exist, continuing...)"
echo ""

# Step 4: Sync from git
echo "📁 Syncing skills from git..."
if [ -d "$HOME/codex-mega-git/PoiesisPetecord" ]; then
    cp -r "$HOME/codex-mega-git/PoiesisPetecord/prompts/"* "$WORKSPACE/skills/debate-arena/" 2>/dev/null || true
    echo "  ✅ Synced"
else
    echo "  ⚠️  Git repo not found, using existing files"
fi
echo ""

# Step: Create memory directories
WORKSPACE="$HOME/.openclaw/agents/PoiesisPetecord/agent/workspace"
MEMORY_DIR="$WORKSPACE/memory"
TEMPLATE_DIR="$MEMORY_DIR/templates"
mkdir -p "$MEMORY_DIR/users"
mkdir -p "$TEMPLATE_DIR"
if [ ! -f "$TEMPLATE_DIR/new-user.json" ]; then
    cp "$(dirname "$0")/../memory/templates/new-user.json" "$TEMPLATE_DIR/" 2>/dev/null || \
    cp "$HOME/codex-mega-git/PoiesisPetecord/memory/templates/new-user.json" "$TEMPLATE_DIR/" 2>/dev/null || \
    echo "  ⚠️  Could not copy new-user.json template"
fi
echo "  ✅ Memory directories ready"
echo ""

# Step 5: Verify
echo "🔍 Verifying..."
openclaw channels list 2>/dev/null | grep -i discord && echo "  ✅ Discord channel" || echo "  ⚠️  Discord not configured"
[ -f "$WORKSPACE/SOUL.md" ] && echo "  ✅ SOUL.md" || echo "  ❌ SOUL.md missing"
[ -f "$WORKSPACE/skills/debate-arena/SKILL.md" ] && echo "  ✅ Debate skill" || echo "  ❌ Debate skill missing"
[ -d "$WORKSPACE/memory/users" ] && echo "  ✅ Memory users dir" || echo "  ❌ Memory users dir missing"
[ -f "$WORKSPACE/memory/templates/new-user.json" ] && echo "  ✅ User template" || echo "  ❌ User template missing"
echo ""

echo "=============================================="
echo "🦞 POIESIS PETE — READY"
echo ""
echo "Start the gateway:"
echo "  openclaw gateway start"
echo ""
echo "Bind Discord to Pete:"
echo "  openclaw agents bind pete --channel discord"
echo ""
echo "Test in Discord:"
echo "  !debate cats vs dogs"
echo ""
echo "Adding more skills later:"
echo "  mkdir -p $WORKSPACE/skills/[skill-name]"
echo "  # Add SKILL.md + prompts to that folder"
echo "=============================================="
