# claude-statusline

Custom status bar for [Claude Code](https://claude.ai/code).

**Preview:**
```
myproject | main | Context 🟢 12k/200k | Session 🟡 48% 2h 11m | Weekly 🟢 13% 3d 8h | Sonnet 4.6
```

## Features

- Git branch
- Context window as token count (`12k/200k`)
- Session (5h) and weekly (7d) usage with reset countdowns
- 4-level color dots: 🟢 🟡 🟠 🔴
- Model name
- Extra credits balance (when applicable)

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/xPrimeTime/claude-statusline/main/install.sh | bash
```

**Requirements:** `jq`, `curl`

## Update

Re-run the install command — it overwrites the script in place.

## Manual setup

1. Download `statusline.sh` to `~/.claude/statusline.sh`
2. Add to `~/.claude/settings.json`:
```json
{
  "statusLine": {
    "type": "command",
    "command": "bash /home/YOUR_USER/.claude/statusline.sh"
  }
}
```
