# time-keeper

An OpenCode agent skill: local date/time awareness, deadline countdowns, and background timers with macOS notifications — built for exam-prep and mentoring workflows.

## What it does

| Command | Purpose |
|---|---|
| `now` | Prints the machine's real local date/time/timezone (never trust the model's context date) |
| `daysuntil "<YYYY-MM-DD[ HH:MM]>" [label]` | Countdown in days/hours/minutes to an exam or deadline (handles past dates too) |
| `timer <minutes> [label]` | Background countdown; on completion fires a macOS notification + sound and prints `TIMER DONE:` so the agent is auto-notified |

## Install

Works with any Agent Skills-compatible CLI. Each skill lives under `skills/<name>/`; point your tool's global skills directory at the skill folder:

**OpenCode** — `~/.config/opencode/skills/`

```bash
cp -r skills/time-keeper ~/.config/opencode/skills/time-keeper
# or, to keep this repo as the single source of truth:
ln -s "$(pwd)/skills/time-keeper" ~/.config/opencode/skills/time-keeper
```

**Claude Code** — `~/.claude/skills/`

```bash
ln -s "$(pwd)/skills/time-keeper" ~/.claude/skills/time-keeper
```

**Codex CLI** — `~/.codex/skills/` (newer releases also read `~/.agents/skills/`)

```bash
ln -s "$(pwd)/skills/time-keeper" ~/.codex/skills/time-keeper
```

Same `SKILL.md` format everywhere — install once, and the skill's `description` makes it auto-trigger in whichever CLI you use.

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

Multi-skill collection layout (one folder per skill, universally discoverable):

```
skills/
└── time-keeper/
    ├── SKILL.md               # skill instructions (frontmatter + usage rules)
    └── scripts/
        └── time-keeper.sh     # the single script: now | daysuntil | timer
```

Adding a new skill = creating `skills/<name>/SKILL.md`.

## License

MIT — anyone can use, modify, and redistribute. See [LICENSE](LICENSE).
