# Contributing

Thanks for your interest. This repository is a configuration and documentation project: it
holds how Continue, Cline and Ollama are put together, not the code of those tools.

## Good contributions

- Results on other hardware (GPU, VRAM, RAM, tokens/s, time to first token).
- Setup variants: native Linux, macOS, Ollama inside WSL, other model combinations.
- Fixes when a tool's settings or file locations change in a new release.
- Shorter, clearer agent rules in `.clinerules/`. Every rule costs context, so shorter is better.

Bugs in Continue, Cline or Ollama themselves belong in their own repositories.

## How

1. Open an issue first for anything bigger than a typo, so we can agree on the approach.
2. Fork, create a branch, and open a pull request against `main`. Direct pushes to `main` are
   blocked, and review conversations must be resolved before merging.
3. Keep one topic per pull request.

## Before you submit

- **No secrets or personal data.** No API keys, tokens, `.env` files, usernames in paths
  (`C:\Users\<name>`, `/home/<name>`), machine names, IP addresses or employer details.
  Use placeholders such as `<you>` or `%USERPROFILE%`.
- **Measure what you claim.** For performance numbers, give the hardware, the Ollama version,
  the model tag, `num_ctx` and how you measured.
- **Test scripts.** Run `bash -n scripts/install.sh` and, if you have it, `shellcheck`.
- Write documentation in English, in plain sentences.

By contributing you agree that your contribution is released under the [MIT License](LICENSE).
