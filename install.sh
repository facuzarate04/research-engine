#!/bin/bash
set -e

# Research Engine - Plugin Installer
# Usage: curl -fsSL https://raw.githubusercontent.com/facuzarate04/research-engine/main/install.sh | bash

INSTALL_DIR="${HOME}/.claude/plugins/re"
REPO_URL="https://github.com/facuzarate04/research-engine.git"
PLUGIN_SOURCE="plugins/re"

echo "Installing Research Engine plugin..."

# Check if Claude Code is available
if ! command -v claude &> /dev/null; then
    echo "Error: Claude Code CLI not found. Install it from https://claude.com/download"
    exit 1
fi

# Check if git is available
if ! command -v git &> /dev/null; then
    echo "Error: git not found."
    exit 1
fi

# Create plugins directory
mkdir -p "${HOME}/.claude/plugins"

# Clone only the plugin directory (sparse checkout)
TEMP_DIR=$(mktemp -d)
cd "$TEMP_DIR"
git clone --depth 1 --filter=blob:none --sparse "$REPO_URL" research-engine 2>/dev/null
cd research-engine
git sparse-checkout set "$PLUGIN_SOURCE" 2>/dev/null

# Copy plugin to Claude Code plugins directory
if [ -d "$INSTALL_DIR" ]; then
    echo "Updating existing installation..."
    rm -rf "$INSTALL_DIR"
fi
cp -r "$PLUGIN_SOURCE" "$INSTALL_DIR"

# Cleanup
rm -rf "$TEMP_DIR"

# Create vault directory
mkdir -p "${HOME}/Research-Vault/data"

echo ""
echo "Research Engine installed successfully!"
echo ""
echo "  Plugin location: ${INSTALL_DIR}"
echo "  Research vault:  ~/Research-Vault/"
echo ""
echo "Usage:"
echo "  claude --plugin-dir ${INSTALL_DIR}"
echo ""
echo "  Then run: /re"
echo ""
echo "Optional: Add Brave Search for better results:"
echo "  See https://github.com/facuzarate04/research-engine#mcp-servers-optional"
