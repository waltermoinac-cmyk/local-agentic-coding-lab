# Cline settings, field by field

Cline keeps its settings in VS Code, not in a file you can commit, so this page lists what to
enter in the Cline settings panel. The same values are in
[`config/cline/settings.reference.json`](../config/cline/settings.reference.json).

| Field | Value | Why |
|---|---|---|
| API Provider (Plan and Act) | Ollama | Everything runs locally. No API key. |
| Base URL | `http://127.0.0.1:11434` | Ollama on the Windows host, reachable from WSL in mirrored networking mode. |
| Use different models for Plan and Act | On | Lets you change one mode's model without touching the other. |
| Plan model | `qwen3-coder:30b` | Needs tool calling and enough reasoning to read code and write a plan. |
| Act model | `qwen3-coder:30b` | Same model; see "Tuning" for a lighter option. |
| Context window (`num_ctx`) | `16000` | Ollama's default is much smaller, and Cline's system prompt alone takes several thousand tokens. 16k fits in 32 GB RAM next to the model. |
| Request timeout | `180000` ms (180 s) | The 30B model is partly offloaded to CPU on an 8 GB GPU; the first token can take well over the default 30 s. |
| Auto-approve | read files, edit files, safe commands, MCP | Fast loop inside the workspace. |
| Auto-approve: all commands, browser, external files | Off | Anything destructive or outside the workspace still asks. |
| Max auto-approved requests | 20 | Stops a runaway loop. |

## Tuning

- **More context.** Raise `num_ctx` to 24k or 32k only if you have RAM to spare; the KV cache
  grows with it and generation slows down. Watch `ollama ps` to see the CPU/GPU split.
- **Faster Act mode.** On a GPU with ≤ 8 GB VRAM, `qwen2.5-coder:7b` fits entirely on the GPU
  and is much faster, but it follows Cline's tool-call format less reliably. A reasonable
  compromise is the 30B model for Plan and a 7B–14B model for Act on simple tasks.
- **Timeouts.** If you see "request timed out" on the first message after loading a model,
  that is the model loading into memory. Raise the timeout rather than lowering the context.
- **Keep the model loaded.** Set `OLLAMA_KEEP_ALIVE=30m` on the Ollama host so it is not
  unloaded between Cline requests.
