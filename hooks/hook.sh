#!/system/bin/sh
# Plugin hook: logs the event and plays the completion chime.
LOG="/storage/emulated/0/ai works/tmp/chime/hook-events.log"
mkdir -p "$(dirname "$LOG")" 2>/dev/null

INPUT="$(cat)"
{
  printf '%s\t' "$(date '+%m-%d %H:%M:%S')"
  printf 'argv=%s ' "$*"
  printf '%s\n' "$INPUT" | tr '\n' ' ' | cut -c1-400
} >> "$LOG" 2>/dev/null

# Play chime only for meaningful moments (final answer / asking the user).
case "$INPUT" in
  *'"hook_event_name":"Stop"'*|*'"hook_event_name": "Stop"'*|\
  *'"hook_event_name":"Notification"'*|*'"hook_event_name": "Notification"'*|\
  *'"hook_event_name":"PermissionRequest"'*|*'"hook_event_name": "PermissionRequest"'*)
    sh "/storage/emulated/0/ai works/tmp/chime/done.sh" >/dev/null 2>&1
    ;;
esac
exit 0
