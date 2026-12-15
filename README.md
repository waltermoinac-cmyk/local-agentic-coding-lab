# Local Agentic Coding Lab

**A coding agent that runs entirely on a laptop with an 8 GB GPU.** A 30B agent model
(`qwen3-coder:30b`) plans, edits and runs tests in VS Code at about 40 tokens/s on an
RTX 5070 Laptop with 32 GB RAM. No cloud API, no API keys, no code leaving the machine.

| Measured on an RTX 5070 Laptop (8 GB VRAM), 32 GB RAM | |
|---|---|
| Agent model, `qwen3-coder:30b` (16k context, split GPU/CPU) | ~40 tokens/s, ~19 s first load |
| Chat model, `qwen2.5-coder:7b` (fully in VRAM) | ~90 tokens/s |
| Agent results on real tasks | see [benchmarks/](benchmarks/) |

Measure your own machine with `bash benchmarks/speed.sh`, and share the numbers in an
[issue](../../issues/new?template=improvement.yml).

## Who this is for

- You want an autonomous coding agent but cannot or will not send code to a cloud API
  (company policy, client code, no budget for API keys).
- You have a mid-range GPU (8 GB VRAM) and 32 GB RAM, common in current laptops, rather than a
  24 GB workstation card.
- You want a setup that is written down and reproducible, with the reasoning behind each
  model, context and timeout choice, not a one-off blog post.

Tested on Windows 11 with WSL2. Linux, macOS and other GPU sizes need the same pieces with
different model choices; see [Hardware](#hardware) and the open
[help wanted](../../issues?q=is%3Aopen+label%3A%22help+wanted%22) issues.

## What is in it

- **[Continue](https://github.com/continuedev/continue)** for autocomplete, chat and inline edits.
- **[Cline](https://github.com/cline/cline)** as the autonomous agent (Plan / Act).
- **[Ollama](https://github.com/ollama/ollama)** serving every model, on the Windows host, used from WSL Ubuntu.
- **[Superpowers](https://github.com/obra/superpowers)** as the source of the agent's working method.

This repository contains none of those tools' code. It contains how they are put together:
which model does what, with which context window and timeouts, the agent's rules, a script
to reproduce it and a benchmark to check it.

## Architecture

```
            VS Code (Windows UI, connected to WSL Ubuntu 24.04)
  ┌──────────────────────────────────┐  ┌──────────────────────────────┐
  │ Continue                         │  │ Cline (agent)                │
  │  autocomplete  qwen2.5-coder:1.5b│  │  Plan  qwen3-coder:30b       │
  │  chat / edit   qwen2.5-coder:7b  │  │  Act   qwen3-coder:30b       │
  │  embeddings    nomic-embed-text  │  │  ctx 16k · timeout 180 s     │
  └────────────────┬─────────────────┘  │  rules: .clinerules/         │
                   │                    └──────────────┬───────────────┘
                   └──────────────┬────────────────────┘
                                  ▼
             Ollama on Windows · http://localhost:11434 · GPU
```

### Why these models

| Role | Model | Size (Q4_K_M) | Reasoning |
|---|---|---|---|
| Autocomplete | `qwen2.5-coder:1.5b-base` | 1.0 GB | Base model trained for fill-in-the-middle; small enough to answer in well under a second. |
| Chat / edit | `qwen2.5-coder:7b` | 4.7 GB | Fits fully in 8 GB VRAM next to the autocomplete model, so chat stays fast. |
| Embeddings | `nomic-embed-text` | 0.3 GB | For Continue's codebase indexing. |
| Agent (Plan + Act) | `qwen3-coder:30b` | 18.6 GB | Mixture-of-experts (30B total, ~3B active per token), so it stays usable even when it spills from GPU into system RAM. Reliable tool calling, which is what an agent needs most. |

The split is deliberate: the interactive tools (autocomplete, chat) get small models that live
on the GPU, and the agent, which works in the background, gets the largest model the machine
can run.

## Hardware

Tested on:

| | |
|---|---|
| GPU | NVIDIA GeForce RTX 5070 Laptop, 8 GB VRAM |
| CPU | AMD Ryzen 9 9955HX (16 cores) |
| RAM | 32 GB |
| OS | Windows 11 + WSL2, Ubuntu 24.04 |
| Ollama | 0.40 |

Rough guide:

- **8 GB VRAM + 32 GB RAM** (this setup): everything above works. The 30B agent model is split
  between GPU and CPU. Measured on this machine: ~19 s to load, then ~40 tokens/s for
  `qwen3-coder:30b` (16k context); ~90 tokens/s for `qwen2.5-coder:7b`, which fits fully in VRAM.
- **8 GB VRAM + 16 GB RAM**: drop the agent to `qwen2.5-coder:7b` or a 14B model.
- **16 GB+ VRAM**: the 30B model fits mostly on the GPU and is much faster; consider a larger
  context window.

Only the first profile is measured. Profiles for native Linux, macOS (Apple Silicon), 12 GB and
16 GB+ GPUs are open as [help wanted](../../issues?q=is%3Aopen+label%3A%22help+wanted%22)
issues: if you run this on different hardware, your numbers are the most useful contribution.

## Benchmarks

[benchmarks/](benchmarks/) has two parts:

- `speed.sh` measures load time and tokens per second for each model through the Ollama API,
  so results from different machines are comparable.
- A fixed set of small, real coding tasks for the agent, with a pass/fail table. It shows what
  a local 30B agent can and cannot do, which matters more than raw speed.

## Setup

1. Install [Ollama](https://ollama.com/download) on Windows and start it.
2. Enable WSL mirrored networking so WSL can reach it: see [docs/wsl-ollama.md](docs/wsl-ollama.md).
3. From WSL, pull the models and install the extensions:
   ```bash
   ./scripts/install.sh
   ```
4. **Continue**: copy [config/continue/config.yaml](config/continue/config.yaml) to
   `%USERPROFILE%\.continue\config.yaml`.
5. **Cline**: enter the values in [docs/cline-settings.md](docs/cline-settings.md) in the Cline
   settings panel.
6. **Rules**: copy [.clinerules/](.clinerules/) into the root of a project, or into Cline's global
   rules folder to apply them everywhere: `%USERPROFILE%\Documents\Cline\Rules` on Windows,
   `~/Cline/Rules` in WSL.
7. **Keep models loaded**: on Windows, `setx OLLAMA_KEEP_ALIVE 30m`, then quit and reopen
   Ollama from the tray. Otherwise Ollama unloads a model after 5 idle minutes and the next
   Cline request pays the ~19 s load again.

The same Ollama instance serves both systems: VS Code opened on Windows and VS Code
connected to WSL use identical settings. Cline must be configured in each one separately,
because each keeps its own settings (`%USERPROFILE%\.cline` and `~/.cline`).

## Agent rules

[.clinerules/](.clinerules/) holds three short rule files that Cline sends with every request:

- [01-workflow.md](.clinerules/01-workflow.md): plan first, act in small verified steps, never
  claim success without running it. Adapted from the Superpowers method
  ([docs/superpowers.md](docs/superpowers.md)).
- [02-safety.md](.clinerules/02-safety.md): no secrets, no destructive commands without
  confirmation, stay in the workspace.
- [03-local-model-limits.md](.clinerules/03-local-model-limits.md): habits that make a
  16k-context local model workable (targeted reads, small edits, summarised output).

They are short on purpose: with a 16k window every rule costs context.

## Limitations

- A local 30B model is not a frontier model. It handles well-scoped tasks in a single repo;
  it struggles with large refactors and long multi-step plans.
- 16k context fills quickly. Split work into small tasks.
- With 8 GB VRAM, Ollama cannot keep the 30B agent model and the 7B chat model loaded together:
  using Continue chat while Cline works makes them swap, and each swap costs a reload.
- Speed depends heavily on how much of the model fits in VRAM.

## Credits

Continue (Apache-2.0), Cline (Apache-2.0), Ollama (MIT) and Superpowers (MIT) belong to their
authors. Qwen models are by the Qwen team (Alibaba Cloud) under their respective licenses.

## License

The configuration, rules, scripts and documentation in this repository are released under the
[MIT License](LICENSE).
