#!/bin/bash
# Poiesis Pete - Bootstrap Script
# Run this to set up the Poiesis Pete workspace

set -e

echo "=== Poiesis Pete Bootstrap ==="

# Check for OpenClaw
if ! command -v openclaw &> /dev/null; then
    echo "ERROR: OpenClaw not found. Install it first."
    echo "  See: https://docs.openclaw.dev"
    exit 1
fi

echo "[1/5] Checking OpenClaw installation... OK"

# Set workspace path
WORKSPACE="${OPENCLAW_WORKSPACE:-$HOME/.openclaw/workspaces/PoiesisPetecord}"
REPO_DIR="$(cd "$(dirname "$0")/.." && pwd)"

echo "[2/5] Workspace path: $WORKSPACE"

# Create workspace if it doesn't exist
mkdir -p "$WORKSPACE"

# Copy core files to workspace
echo "[3/5] Copying core files..."
cp "$REPO_DIR/SOUL.md" "$WORKSPACE/"
cp "$REPO_DIR/IDENTITY.md" "$WORKSPACE/"
cp "$REPO_DIR/AGENTS.md" "$WORKSPACE/"
cp "$REPO_DIR/TOOLS.md" "$WORKSPACE/"
cp "$REPO_DIR/MEMORY.md" "$WORKSPACE/"

# Copy prompts
echo "[4/5] Copying prompts..."
mkdir -p "$WORKSPACE/prompts"
cp -r "$REPO_DIR/prompts/"* "$WORKSPACE/prompts/"

# Copy skills
echo "[5/5] Copying skills..."
mkdir -p "$WORKSPACE/skills"
cp -r "$REPO_DIR/skills/"* "$WORKSPACE/skills/"

echo ""
echo "=== Bootstrap Complete ==="
echo ""
echo "Next steps:"
echo "  1. Install required skills:"
echo "     openclaw skills install agent-discord-skills"
echo "     openclaw skills install agent-memory"
echo "     openclaw skills install chitin"
echo ""
echo "  2. Configure your Discord bot token in OpenClaw config"
echo ""
echo "  3. Start OpenClaw:"
echo "     openclaw start"
echo ""
echo "  4. In your Discord server, try:"
echo '     !debate "Is cereal soup?"'
echo ""
echo "See docs/architecture.md for full deployment options."
