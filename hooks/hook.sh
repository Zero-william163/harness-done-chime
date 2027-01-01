#!/system/bin/sh
# Plugin hook: records the event and plays the completion chime.
LOG="/storage/emulated/0/ai works/tmp/chime/hook-events.log"
CHIME="/storage/emulated/0/ai works/tmp/chime/done.sh"
mkdir -p "$(dirname "$LOG")" 2>/dev/null

INPUT="$(cat)"
{
  printf '%s\t' "$(date '+%m-%d %H:%M:%S')"
  printf '%s\n' "$INPUT" | tr '\n' ' ' | cut -c1-400
} >> "$LOG" 2>/dev/null

# Every event this plugin subscribes to (stop / notification / permission
# request / ask_user tool use) means the run is handing control to the user.
if [ -f "$CHIME" ]; then
  sh "$CHIME" >/dev/null 2>&1
fi
exit 0
