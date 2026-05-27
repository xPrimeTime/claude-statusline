#!/bin/bash
set -e

SCRIPT_URL="https://raw.githubusercontent.com/xPrimeTime/claude-statusline/main/statusline.sh"
SCRIPT_PATH="$HOME/.claude/statusline.sh"
SETTINGS_PATH="$HOME/.claude/settings.json"

# Download script
mkdir -p "$HOME/.claude"
curl -fsSL "$SCRIPT_URL" -o "$SCRIPT_PATH"
chmod +x "$SCRIPT_PATH"
echo "Downloaded statusline.sh → $SCRIPT_PATH"

# Patch settings.json
if [ ! -f "$SETTINGS_PATH" ]; then
    echo '{}' > "$SETTINGS_PATH"
fi

if command -v jq >/dev/null 2>&1; then
    tmp=$(mktemp)
    jq --arg path "$SCRIPT_PATH" \
        '.statusLine = {"type": "command", "command": ("bash " + $path)}' \
        "$SETTINGS_PATH" > "$tmp" && mv "$tmp" "$SETTINGS_PATH"
    echo "Patched $SETTINGS_PATH"
else
    echo ""
    echo "jq not found — add this to $SETTINGS_PATH manually:"
    echo '  "statusLine": {"type": "command", "command": "bash '"$SCRIPT_PATH"'"}'
fi

echo ""
echo "Done. Restart Claude Code to apply."
