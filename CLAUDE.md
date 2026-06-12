@AGENTS.md

## Claude Code Adapter

Claude Code should treat `AGENTS.md` as the shared DailyStruggleOS contract.
Start with `START_HERE.md` for human onboarding and `.dailystruggleos/BOOT.md`
for the boot sequence.

Keep this adapter small. Put durable cross-agent behavior in `AGENTS.md`, not
in duplicate tool-specific rule files.
