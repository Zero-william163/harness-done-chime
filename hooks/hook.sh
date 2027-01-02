#!/system/bin/sh
# Plugin hook: records the event and plays the completion / fault chime.
LOG="/storage/emulated/0/ai works/tmp/chime/hook-events.log"
CHIME="/storage/emulated/0/ai works/tmp/chime/done.sh"
mkdir -p "$(dirname "$LOG")" 2>/dev/null

INPUT="$(cat)"
{
  printf '%s\t' "$(date '+%m-%d %H:%M:%S')"
  printf '%s\n' "$INPUT" | tr '\n' ' ' | cut -c1-400
} >> "$LOG" 2>/dev/null

# Fault / unexpected-stop events get a stronger chime and longer vibration.
FAULT=""
case "$INPUT" in
  *PostToolUseFailure*|*SessionEnd*|*SubagentStop*|\
  *'"stop_reason":"error"'*|*'"is_error":true'*|*'异常'*|*'意外停止'*)
    FAULT="fault"
    ;;
esac

if [ -f "$CHIME" ]; then
  sh "$CHIME" $FAULT >/dev/null 2>&1
fi
exit 0
