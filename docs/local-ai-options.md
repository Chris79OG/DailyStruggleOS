# Local AI Options

DailyStruggleOS is file-based, so it does not require a specific cloud model.
Users can run it in three modes:

| Mode | Best for | Tradeoff |
| --- | --- | --- |
| Cloud | strongest general reasoning, easiest setup | private context may be sent to a provider |
| Local | maximum privacy and control | depends on local GPU/RAM, model quality and tool support |
| Hybrid | sensitive work local, hard reasoning cloud | requires clearer user choices |

## What "Local" Means

Local mode means:

- the DailyStruggleOS folder stays on the user's machine
- the model runs through a local runtime such as Ollama or LM Studio
- the agent does not use web search, connectors, uploads or external account
  actions unless the user explicitly asks
- the user understands that local models can be slower or less capable than the
  strongest hosted models

GPU acceleration helps a lot, but it is not a hard requirement for every model.
Small models can run on CPU, usually slower. Larger models need enough RAM/VRAM.
Do not guess exact hardware requirements; ask the local runtime or model page.

## Recommended Local Routes

### Codex CLI

Codex supports local OSS providers directly:

```bash
codex --oss --local-provider ollama
codex --oss --local-provider lmstudio
```

Users can also set a default in their Codex config:

```toml
oss_provider = "ollama" # or "lmstudio"
```

Use this route first when the user wants DailyStruggleOS plus agentic file work
with a local model.

### Ollama

Ollama can run local models and exposes OpenAI-compatible endpoints. A typical
shape is:

```bash
ollama pull <model-name>
ollama serve
```

Then point compatible tools at the local endpoint, usually:

```text
http://localhost:11434/v1
```

Exact model names and capabilities vary. For agentic work, prefer a model that
handles instructions and tool-use well.

### LM Studio

LM Studio can serve local models from the Developer tab or CLI. Its default
OpenAI-compatible base URL is commonly:

```text
http://localhost:1234/v1
```

LM Studio is a good route for users who prefer a GUI for downloading, loading
and serving local models.

### Cursor And Other Editors

Cursor and similar editors may support local models through custom models,
bring-your-own-key settings or an OpenAI-compatible base URL override. Treat
this as version- and account-dependent.

If the editor offers an OpenAI-compatible base URL field, try:

```text
Ollama:    http://localhost:11434/v1
LM Studio: http://localhost:1234/v1
```

If the editor cannot reliably use the local endpoint for agent/tool workflows,
keep DailyStruggleOS in the same folder and use Codex CLI, OpenCode or another
local-capable agent for the private setup work.

## Onboarding Prompt For Local-First Users

```text
Boot DailyStruggleOS.
I want a local-first setup. Please check whether my current agent can use
Ollama, LM Studio or another local OpenAI-compatible endpoint. Do not use web
search, connectors, uploads or external account actions unless I explicitly ask.
Keep private context in ignored local files.
```

## Agent Checklist

When a user asks for local mode:

1. Ask whether they already use Ollama, LM Studio or another local runtime.
2. Ask whether their machine has a GPU only if it matters for model choice.
3. Prefer the simplest local route first; do not turn onboarding into a hardware
   benchmark.
4. Record the chosen mode in `.dailystruggleos/STATE.local.md`.
5. Keep cloud fallback explicit: "I can use a hosted model for harder reasoning
   only if you approve it."

## Sources To Recheck

These links are intentionally included so future agents can recheck current
tool behavior before giving setup commands:

- Codex OSS/local providers:
  https://developers.openai.com/codex/config-advanced
- Codex config reference:
  https://developers.openai.com/codex/config-reference
- Ollama OpenAI compatibility:
  https://docs.ollama.com/api/openai-compatibility
- LM Studio OpenAI compatibility:
  https://lmstudio.ai/docs/developer/openai-compat
- LM Studio local server:
  https://lmstudio.ai/docs/developer/core/server
- Cursor API keys:
  https://cursor.com/help/models-and-usage/api-keys

