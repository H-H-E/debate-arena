#!/bin/bash
set -e

echo "⚖️  Debate Arena — OpenClaw Discord Deployment"
echo "=============================================="
echo ""

# Step 1: Check for Discord bot token
if [ -z "$DISCORD_BOT_TOKEN" ]; then
    echo "❌ DISCORD_BOT_TOKEN not set."
    echo ""
    echo "Do this first:"
    echo "  1. Go to https://discord.com/developers/applications"
    echo "  2. Click 'New Application' → name it 'CourtBot'"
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
    echo "  7. Open the generated URL to invite the bot to your server"
    echo ""
    echo "Then run:"
    echo "  export DISCORD_BOT_TOKEN='your_token_here'"
    echo "  bash $0"
    exit 1
fi

echo "✅ Discord token found"
echo ""

# Step 2: Add Discord channel to OpenClaw
echo "📡 Adding Discord channel to OpenClaw..."
openclaw channels add --channel discord --token "$DISCORD_BOT_TOKEN" --name "CourtBot"
echo ""

# Step 3: Create the debate-arena agent
echo "🤖 Creating debate-arena agent..."
openclaw agents add debate-arena \
    --workspace ~/.openclaw/agents/debate-arena/agent/workspace \
    --non-interactive \
    --json 2>/dev/null || echo "(agent may already exist, continuing...)"
echo ""

# Step 4: Bind Discord to the debate-arena agent
echo "🔗 Binding Discord channel to debate-arena agent..."
openclaw agents bind --help >/dev/null 2>&1
echo ""
echo "Run this to bind (replace CHANNEL_ID with your Discord channel):"
echo "  openclaw agents bind debate-arena --channel discord --channel-id CHANNEL_ID"
echo ""

# Step 5: Sync prompts from git
echo "📁 Syncing prompts from git repo..."
cp -r ~/codex-mega-git/debate-arena/prompts/* ~/.openclaw/agents/debate-arena/agent/workspace/prompts/
echo "  ✅ Prompts synced"
echo ""

# Step 6: Verify
echo "🔍 Verifying setup..."
openclaw channels list 2>/dev/null | grep -i discord && echo "  ✅ Discord channel configured" || echo "  ⚠️  Discord channel not found"
ls ~/.openclaw/agents/debate-arena/agent/workspace/SOUL.md >/dev/null 2>&1 && echo "  ✅ SOUL.md present" || echo "  ❌ SOUL.md missing"
ls ~/.openclaw/agents/debate-arena/agent/workspace/prompts/judge.md >/dev/null 2>&1 && echo "  ✅ Prompts present" || echo "  ❌ Prompts missing"
echo ""

echo "=============================================="
echo "⚖️  DEPLOYMENT STEPS COMPLETE"
echo ""
echo "Next steps:"
echo "  1. Start the gateway:  openclaw gateway start"
echo "  2. Check status:       openclaw channels status"
echo "  3. Test in Discord:    Type !debate cats vs dogs"
echo ""
echo "For Android (AndClaw):"
echo "  1. Install AndClaw on your phone"
echo "  2. Copy ~/.openclaw/ to the phone"
echo "  3. Run: openclaw gateway start (on phone)"
echo ""
echo "To update prompts after editing:"
echo "  cp -r ~/codex-mega-git/debate-arena/prompts/* ~/.openclaw/agents/debate-arena/agent/workspace/prompts/"
echo "=============================================="
