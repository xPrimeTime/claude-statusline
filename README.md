# claude-statusline

Custom statusline for [Claude Code](https://claude.ai/code) with real-time usage tracking.

```
myproject | main | Context 🟢 12k/200k | Session 🟡 48% 2h 11m | Weekly 🟢 13% 3d 8h | Sonnet 4.6
```

---

## What it shows

| Segment | Example | Description |
|---|---|---|
| **Directory** | `myproject` | Current working directory name |
| **Git branch** | `main` | Active branch (hidden if not a git repo) |
| **Context** | `Context 🟢 12k/200k` | Tokens used vs total context window size |
| **Session** | `Session 🟡 48% 2h 11m` | 5-hour usage limit — how much you've used, plus time until it resets |
| **Weekly** | `Weekly 🟢 13% 3d 8h` | 7-day usage limit — same format |
| **Model** | `Sonnet 4.6` | Active Claude model |
| **Credits** | `$1.20/$8.80` | Extra usage credits spent / remaining (only shown if you have a credit balance) |

### Dot colors

The 🟢 🟡 🟠 🔴 dots change based on how much is remaining:

| Dot | Remaining | Meaning |
|---|---|---|
| 🟢 | > 50% | Plenty left |
| 🟡 | 30–50% | Getting used |
| 🟠 | 10–30% | Running low |
| 🔴 | < 10% | Nearly exhausted |

**Context** remaining goes down as you use it. **Session** and **Weekly** remaining goes down as you send messages — the dot turns red when you're close to your rate limit.

---

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/xPrimeTime/claude-statusline/main/install.sh | bash
```

Requires `jq` and `curl`. Then restart Claude Code.

## Update

Re-run the same install command — it overwrites the script in place.

## Manual setup

1. Copy `statusline.sh` to `~/.claude/statusline.sh`
2. Add to `~/.claude/settings.json`:

```json
{
  "statusLine": {
    "type": "command",
    "command": "bash /home/YOUR_USER/.claude/statusline.sh"
  }
}
```
