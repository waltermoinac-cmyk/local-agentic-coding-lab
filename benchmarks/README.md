# Benchmarks

Two questions matter for a local agent: is it fast enough to use, and can it actually finish a
task? This folder measures both, in a way anyone can repeat on their own hardware.

## 1. Speed

```bash
bash benchmarks/speed.sh                      # the models of this setup
bash benchmarks/speed.sh qwen2.5-coder:14b    # or any models you want to compare
NUM_CTX=32000 bash benchmarks/speed.sh   # with a different context window
```

For each model it reports the cold load time and the warm prompt and generation speed, using
Ollama's own counters (`load_duration`, `prompt_eval_*`, `eval_*`). It needs `curl` and
`python3`, and works from WSL, Linux or macOS. Set `OLLAMA_URL` if Ollama runs elsewhere.

## 2. Agent tasks

[tasks/](tasks/) holds five small Python tasks, each with failing tests. They cover what an
agent does all day, from easy to hard:

| Task | What it tests |
|---|---|
| [01-off-by-one](tasks/01-off-by-one/) | Find and fix two bugs from failing tests in one file. |
| [02-unicode-slugify](tasks/02-unicode-slugify/) | Implement a function to a spec with edge cases (accents, punctuation). |
| [03-rename-across-files](tasks/03-rename-across-files/) | Rename a function across a package and update every caller. |
| [04-traceback-fix](tasks/04-traceback-fix/) | Start from a user-reported traceback, not from a test run. |
| [05-multi-file-feature](tasks/05-multi-file-feature/) | Plan, then add a feature across two files with new exception types. |

### How to run a task

1. Copy the task folder into an empty workspace and open it in VS Code, with the
   [.clinerules/](../.clinerules/) of this repository in place.
2. Make sure `pytest` is installed (`pip install pytest`).
3. Start a new Cline task in **Plan** mode and paste the contents of `TASK.md`. Let it plan,
   switch to **Act**, and let it work. Do not give hints.
4. When it stops, run `python -m pytest -q` yourself.

A task **passes** when all tests pass and the test file is unchanged (`git diff` on it is
empty). Record the wall-clock time from the first prompt to the agent's last message, and
how many times you had to approve something or step in.

### Results

Hardware: RTX 5070 Laptop (8 GB VRAM), Ryzen 9 9955HX, 32 GB RAM, Windows 11 + WSL2,
Ollama 0.40. Agent: `qwen3-coder:30b`, `num_ctx` 16000.

| Task | Result | Time | Interventions | Notes |
|---|---|---|---|---|
| 01-off-by-one | not run yet | | | |
| 02-unicode-slugify | not run yet | | | |
| 03-rename-across-files | not run yet | | | |
| 04-traceback-fix | not run yet | | | |
| 05-multi-file-feature | not run yet | | | |

Results from other hardware or other models are welcome: open an issue with the
"Improvement or new variant" template and choose "Benchmark results".

### Rules for adding a task

- Small enough to fit in a 16k context window, including the agent's system prompt.
- Standard library plus `pytest` only.
- The tests must fail as shipped and pass with a reasonable fix. Do not commit the fix.
