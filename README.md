# done-chime

AndroidHarness / Claude Code plugin: plays a chime (and asks the phone to vibrate) when a run finishes or needs the user.

- `Stop` hook: fires when the agent finishes a turn.
- `Notification` hook: fires when the agent is waiting for the user's input or permission.
- `PermissionRequest` hook: fires when an approval card is shown.

The commands in `hooks/hook.sh` call the local chime script and log every event to `/storage/emulated/0/ai works/tmp/chime/hook-events.log`.
