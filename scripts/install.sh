#!/usr/bin/env bash
# Pull the Ollama models and install the VS Code extensions used by this setup.
# Run from WSL (or any Linux/macOS shell). Ollama may run on the Windows host:
# the script talks to it over HTTP, so the `ollama` CLI is not required in WSL.
set -euo pipefail

OLLAMA_URL="${OLLAMA_URL:-http://localhost:11434}"

MODELS=(
  "qwen3-coder:30b"          # Cline: Plan + Act (agent)
  "qwen2.5-coder:7b"         # Continue: chat / edit / apply
  "qwen2.5-coder:1.5b-base"  # Continue: autocomplete
  "nomic-embed-text:latest"  # Continue: embeddings
)

EXTENSIONS=(
  "continue.continue"        # Continue
  "saoudrizwan.claude-dev"   # Cline
)

echo "==> Checking Ollama at ${OLLAMA_URL}"
if ! version=$(curl -fsS --max-time 5 "${OLLAMA_URL}/api/version"); then
  echo "Ollama is not reachable at ${OLLAMA_URL}." >&2
  echo "Start Ollama (on Windows: the Ollama app) and, for WSL, see docs/wsl-ollama.md." >&2
  exit 1
fi
echo "    ${version}"

for m in "${MODELS[@]}"; do
  echo "==> Pulling ${m}"
  curl -fsS "${OLLAMA_URL}/api/pull" -d "{\"model\": \"${m}\", \"stream\": false}" >/dev/null
done

if command -v code >/dev/null 2>&1; then
  for e in "${EXTENSIONS[@]}"; do
    echo "==> Installing VS Code extension ${e}"
    code --install-extension "${e}" --force >/dev/null
  done
else
  echo "==> 'code' not found in PATH; install these extensions manually: ${EXTENSIONS[*]}"
fi

echo "==> Installed models:"
curl -fsS "${OLLAMA_URL}/api/tags" \
  | python3 -c 'import sys,json; [print("    "+m["name"]) for m in json.load(sys.stdin)["models"]]'

cat <<MSG

Next steps:
  1. Copy config/continue/config.yaml to your Continue config folder (see README).
  2. Enter the values from config/cline/settings.reference.json in the Cline settings panel
     (see docs/cline-settings.md).
  3. Copy .clinerules/ into the root of each project where you use Cline.
MSG
