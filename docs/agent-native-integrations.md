# Agent-Native Integrations

DailyStruggleOS soll nicht an einen bestimmten Agenten gebunden sein. Der
gemeinsame Vertrag ist `AGENTS.md`; tool-spezifische Dateien sind nur Adapter.

## Agent Start Prompt

Wenn du das GitHub-Repo, eine ZIP-Datei oder einen lokalen Ordner an einen
Agenten gibst, nutze zuerst diesen Prompt:

```text
Boot DailyStruggleOS.
Use START_HERE.md for the human overview.
Use AGENTS.md -> .dailystruggleos/BOOT.md as the agent boot path.
Keep private user data local. Do not upload, send, deploy, delete, publish or
connect external accounts unless I give exact specs.
Guide me through the first useful setup without making a complicated system.
```

## Connection Map

| Agent | What it should read | DailyStruggleOS adapter | Notes |
| --- | --- | --- | --- |
| Codex | `AGENTS.md` automatically in supported Codex surfaces | Native `AGENTS.md` | Best default for this repo. Keep instructions concise and project-rooted. |
| Claude Code | `CLAUDE.md` at project root | `CLAUDE.md` imports `AGENTS.md` | Claude treats memory as context, not hard enforcement. Keep exact external-action specs separate. |
| Cursor | Project/User/Team Rules plus `AGENTS.md`; skills for procedural workflows | Use `AGENTS.md`; optional Cursor rules later | Do not duplicate the whole contract in `.cursor/rules/` unless a team needs path-scoped rules. |
| OpenCode | `AGENTS.md` project rules | Native `AGENTS.md` | OpenCode also supports primary agents, subagents and `opencode.json`; not needed for the starter. |
| OpenClaw | Workspace/project instructions plus skills | Use `AGENTS.md`; optional skills later | Good for chat/gateway setups. Treat third-party skills and connected channels as higher-risk. |
| Hermes | `.hermes.md`, then `AGENTS.md`, then `CLAUDE.md`, then `.cursorrules` | Native `AGENTS.md` | Since `AGENTS.md` has priority over `CLAUDE.md`, this repo should load cleanly. |

## Per-Agent Notes

### Codex

Codex documentation says Codex reads `AGENTS.md` files before doing work and
layers global guidance with project-specific files. For DailyStruggleOS that
means the root `AGENTS.md` should remain the main contract. Do not hide core
behavior in a long prompt or old chat history.

Recommended Codex first ask:

```text
Boot DailyStruggleOS and run the 15-minute onboarding. Keep it lean.
```

### Claude Code

Claude Code reads `CLAUDE.md`, not `AGENTS.md` directly. The recommended
solution is a tiny `CLAUDE.md` that imports `AGENTS.md` with `@AGENTS.md`.
This repo includes that adapter so Claude users do not need a separate copy of
the rules.

Recommended Claude Code first ask:

```text
Open this repo, load CLAUDE.md, then boot DailyStruggleOS.
```

### Cursor

Cursor documents persistent rules and Agent Skills. For this starter, prefer
the root `AGENTS.md` plus normal file context. Add `.cursor/rules/*.mdc` only
if a team needs path-scoped guidance later.

Recommended Cursor first ask:

```text
Use AGENTS.md as the project contract. Boot DailyStruggleOS and help me set up
only the first useful files.
```

### OpenCode

OpenCode uses `AGENTS.md` for custom project instructions. It also has Build
and Plan agents plus subagents, but DailyStruggleOS does not require custom
OpenCode configuration for v1.

Recommended OpenCode first ask:

```text
Boot DailyStruggleOS. Use AGENTS.md and do not scan all private folders.
```

### OpenClaw

OpenClaw can run agents through chat and gateway-style surfaces. That makes it
useful for mobile or messaging workflows, but external channels increase the
need for privacy discipline. Use the same boot contract and avoid syncing
private folders unless the user explicitly wants that.

Recommended OpenClaw first ask:

```text
Use this repo as a local DailyStruggleOS workspace. Read AGENTS.md and keep all
private user content inside ignored local files.
```

### Hermes

Hermes documents a context-file priority order where `.hermes.md` wins first,
then `AGENTS.md`, then `CLAUDE.md`, then `.cursorrules`. Because this repo has
`AGENTS.md`, Hermes should use it as the main project context.

Recommended Hermes first ask:

```text
Boot DailyStruggleOS using AGENTS.md as the project context.
```

## Existing Apps And Notes Tools

DailyStruggleOS should integrate with what the user already has instead of
forcing a migration. During onboarding, ask one compact question:

```text
Where do your real notes, documents, email and tasks currently live?
Examples: Obsidian, Apple Notes, Notion, Google Drive, Outlook, Gmail, local
folders, paper scans, WhatsApp/Telegram exports.
```

Then choose the lightest useful bridge:

- link to the existing source
- summarize selected exports
- create an index file
- copy only user-approved snippets into local notes
- keep DailyStruggleOS as a routing layer, not the only database

## Local Model Routes

DailyStruggleOS can run with cloud, local or hybrid model setups. If the user
asks for a private/local-first workflow, read `docs/local-ai-options.md` before
giving tool-specific setup advice.

Current reliable paths:

- Codex CLI supports local OSS providers with `--oss --local-provider ollama`
  or `--oss --local-provider lmstudio`.
- Ollama exposes local OpenAI-compatible endpoints, including Responses API
  support in current versions.
- LM Studio can serve local models on `localhost` and provides
  OpenAI-compatible endpoints.
- Cursor and similar editors may work through custom model/API-key/base-URL
  settings, but this is version- and account-dependent. Verify the current
  setting before promising a local workflow.

Local mode should also disable accidental cloud surfaces: no web search,
connectors, uploads, account actions or external sync unless the user explicitly
approves them.

## Sources

- OpenAI Codex AGENTS.md docs: https://developers.openai.com/codex/guides/agents-md
- OpenAI Codex Skills docs: https://developers.openai.com/codex/skills
- OpenAI Codex local OSS providers: https://developers.openai.com/codex/config-advanced
- OpenAI Codex config reference: https://developers.openai.com/codex/config-reference
- Ollama OpenAI compatibility: https://docs.ollama.com/api/openai-compatibility
- LM Studio OpenAI compatibility: https://lmstudio.ai/docs/developer/openai-compat
- LM Studio local server: https://lmstudio.ai/docs/developer/core/server
- Cursor API keys: https://cursor.com/help/models-and-usage/api-keys
- AGENTS.md open format: https://agents.md/
- Claude Code memory docs: https://code.claude.com/docs/en/memory
- Cursor rules docs: https://cursor.com/docs/rules
- Cursor skills docs: https://cursor.com/docs/skills
- OpenCode rules docs: https://opencode.ai/docs/rules/
- OpenCode agents docs: https://opencode.ai/docs/agents/
- OpenClaw default AGENTS reference: https://docs.openclaw.ai/reference/AGENTS.default
- OpenClaw skills docs: https://docs.openclaw.ai/tools/skills
- Hermes context files docs: https://hermes-agent.nousresearch.com/docs/user-guide/features/context-files
- Hermes skills docs: https://hermes-agent.nousresearch.com/docs/user-guide/features/skills
