# done-chime

AndroidHarness / Claude Code plugin: plays a chime (and asks the phone to vibrate) whenever a run finishes, hands control back to the user, or stops unexpectedly.

Subscribed events:
- `Stop` — turn finished
- `Notification` / `PermissionRequest` — waiting for the user or approval
- `PreToolUse` (`ask_user`) — a choice card is shown
- `PostToolUseFailure` — a tool failed
- `SessionEnd` — session ended (including an interrupted/abnormal end)
- `SubagentStop` — a subagent stopped

All events call `sh "$CLAUDE_PLUGIN_ROOT/hooks/hook.sh"`, which logs to `/storage/emulated/0/ai works/tmp/chime/hook-events.log` and triggers the local chime script.
