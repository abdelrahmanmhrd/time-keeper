#!/bin/bash
# time-keeper.sh — local date/time, countdowns, and background timers (macOS/BSD date)
set -u

SCRIPT_NAME="time-keeper"

usage() {
    echo "usage:"
    echo "  $SCRIPT_NAME.sh now"
    echo "  $SCRIPT_NAME.sh daysuntil \"YYYY-MM-DD[ HH:MM]\" [label]"
    echo "  $SCRIPT_NAME.sh timer <minutes> [label]"
    exit 1
}

notify() {
    # macOS notification + sound; harmless failure if headless
    osascript -e "display notification \"$1\" with title \"⏰ Time Keeper\" sound name \"Glass\"" >/dev/null 2>&1
}

cmd="${1:-}"

case "$cmd" in
    now)
        date "+%A, %d %B %Y — %H:%M:%S (%Z)"
        ;;

    daysuntil)
        [ $# -lt 2 ] && usage
        target_spec="$2"
        label="${3:-target}"
        # BSD date: parse "YYYY-MM-DD" or "YYYY-MM-DD HH:MM"
        target_epoch=$(date -j -f "%Y-%m-%d %H:%M" "$target_spec" "+%s" 2>/dev/null \
            || date -j -f "%Y-%m-%d" "$target_spec" "+%s" 2>/dev/null)
        [ -z "$target_epoch" ] && { echo "cannot parse date: $target_spec (use YYYY-MM-DD[ HH:MM])"; exit 2; }
        now_epoch=$(date "+%s")
        diff=$(( target_epoch - now_epoch ))
        if [ "$diff" -lt 0 ]; then
            diff=$(( -diff ))
            days=$(( diff / 86400 ))
            hours=$(( (diff % 86400) / 3600 ))
            echo "\"$label\" was $days day(s) and $hours hour(s) ago."
        else
            days=$(( diff / 86400 ))
            hours=$(( (diff % 86400) / 3600 ))
            mins=$(( (diff % 3600) / 60 ))
            echo "$label: in $days day(s), $hours hour(s), $mins minute(s)."
        fi
        ;;

    timer)
        [ $# -lt 2 ] && usage
        minutes="$2"
        label="${3:-timer}"
        case "$minutes" in
            ''|*[!0-9]*) echo "minutes must be a positive integer"; exit 2 ;;
        esac
        echo "ARMED: ${minutes}m — $label"
        sleep $(( minutes * 60 ))
        notify "Time's up: $label (${minutes}m)"
        echo "TIMER DONE: $label (${minutes}m)"
        ;;

    *)
        usage
        ;;
esac
