---
name: time-keeper
description: Always know the student's current local date and time, compute countdowns to exams and deadlines, and run background timers with macOS notifications (exam mocks, pomodoros, breaks, reminders). Trigger whenever the user asks for the time or date, mentions a deadline or exam date, asks to set a timer/countdown/reminder, or at session bootstrap to stamp the session with the real local time instead of trusting context date. Also use for "how long until X", "remind me in N minutes", timed drills and mock exams.
---

# Time Keeper

Local time, countdowns, and background timers for this machine (macOS, BSD date).

## When to use

1. **Session bootstrap / whenever the local date or time matters** — the model-context date can be stale or wrong for the student's timezone. Never guess; run the script.
2. **Timers** — mock exams, timed drills, pomodoros, breaks. The script sleeps in the background and fires a macOS notification + sound when time is up; the agent is notified automatically when the background command completes and should then tell the student.
3. **Countdowns** — "how long until my exam on Dec 9 9:00".

## How to use

One script, three subcommands (always run with the `shell` tool):

```bash
bash ~/.config/opencode/skills/time-keeper/scripts/time-keeper.sh now
bash ~/.config/opencode/skills/time-keeper/scripts/time-keeper.sh daysuntil "2026-12-09 09:00" "C++ exam"
bash ~/.config/opencode/skills/time-keeper/scripts/time-keeper.sh timer 60 "Mock 2 exam"
```

- `now` — prints local date, time, timezone.
- `daysuntil "<YYYY-MM-DD[ HH:MM]>" [label]` — days/hours/minutes remaining (accepts past dates too, prints "passed N days ago").
- `timer <minutes> [label]` — **run in the background** (shell tool `background: true`). It sleeps, then fires `display notification` with sound via osascript and prints `TIMER DONE: <label>`. When the background completion notification arrives, announce it to the student immediately.

## Rules

- Timers MUST be backgrounded — never block the conversation on `sleep`.
- Tell the student the timer is armed and what it will announce, then continue working.
- If `osascript` fails (headless context), the script still prints TIMER DONE to stdout — the completion notification reaches the agent regardless.
- For a timed exam, also record the start time (`now`) so elapsed time can be verified at submission.
