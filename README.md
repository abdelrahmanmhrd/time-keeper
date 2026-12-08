# time-keeper

An OpenCode agent skill: local date/time awareness, deadline countdowns, and background timers with macOS notifications — built for exam-prep and mentoring workflows.

## What it does

| Command | Purpose |
|---|---|
| `now` | Prints the machine's real local date/time/timezone (never trust the model's context date) |
| `daysuntil "<YYYY-MM-DD[ HH:MM]>" [label]` | Countdown in days/hours/minutes to an exam or deadline (handles past dates too) |
| `timer <minutes> [label]` | Background countdown; on completion fires a macOS notification + sound and prints `TIMER DONE:` so the agent is auto-notified |

## Install (OpenCode)

Copy or symlink the skill into the global skills directory:

```bash
cp -r . ~/.config/opencode/skills/time-keeper
# or, to keep this repo as the single source of truth:
ln -s "$(pwd)" ~/.config/opencode/skills/time-keeper
```

For Claude Code: `~/.claude/skills/time-keeper`.

## Usage

```bash
bash ~/.config/opencode/skills/time-keeper/scripts/time-keeper.sh now
bash ~/.config/opencode/skills/time-keeper/scripts/time-keeper.sh daysuntil "2026-12-09 09:00" "C++ exam"
bash ~/.config/opencode/skills/time-keeper/scripts/time-keeper.sh timer 60 "Mock exam"
```

Run `timer` in the background — it blocks for the full duration, then notifies.

## Requirements

- macOS (BSD `date`; `osascript` for notifications — degrades gracefully to stdout-only if unavailable)
- No dependencies

## Structure

```
SKILL.md               # skill instructions (frontmatter + usage rules)
scripts/time-keeper.sh # the single script: now | daysuntil | timer
```

## License

MIT — anyone can use, modify, and redistribute. See [LICENSE](LICENSE).
