# Safety

- Never print, log, copy or commit secrets: API keys, tokens, passwords, `.env` files, SSH keys.
- Do not read or edit files outside the current workspace unless asked.
- Do not run destructive commands (`rm -rf`, `git reset --hard`, `git push --force`, dropping
  databases, formatting disks) without explicit confirmation in the chat.
- Do not install global packages or change system configuration; use a project virtualenv or
  local `node_modules`.
- Do not send workspace content to external services. This setup is local by design.
