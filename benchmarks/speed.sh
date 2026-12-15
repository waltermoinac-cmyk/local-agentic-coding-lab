#!/usr/bin/env bash
# Measure load time and generation speed of each model through the Ollama API.
# Works from WSL, Linux or macOS. Ollama may run on another host: set OLLAMA_URL.
#
# Usage:
#   bash benchmarks/speed.sh                      # default models of this setup
#   bash benchmarks/speed.sh qwen2.5-coder:14b    # any models you want to compare
#
# Each model is unloaded first, so the first run includes the load time (cold start),
# then measured again while loaded (warm). Numbers come from Ollama's own counters.
set -euo pipefail

OLLAMA_URL="${OLLAMA_URL:-http://localhost:11434}"
NUM_CTX="${NUM_CTX:-16000}"

if [ "$#" -gt 0 ]; then
  MODELS=("$@")
else
  MODELS=("qwen3-coder:30b" "qwen2.5-coder:7b" "qwen2.5-coder:1.5b-base")
fi

PROMPT='Write a Python function that parses an ISO 8601 date string and returns the day of the week. Include a docstring and three unit tests.'

command -v python3 >/dev/null || { echo "python3 is required" >&2; exit 1; }
curl -fsS --max-time 5 "${OLLAMA_URL}/api/version" >/dev/null || {
  echo "Ollama is not reachable at ${OLLAMA_URL}" >&2; exit 1; }

run() {
  # $1 model, prints: load_s prompt_tps gen_tps gen_tokens
  local body
  body=$(python3 -c 'import json,sys; print(json.dumps({"model": sys.argv[1], "prompt": sys.argv[2], "stream": False, "options": {"num_ctx": int(sys.argv[3]), "num_predict": 256, "temperature": 0}}))' "$1" "$PROMPT" "$NUM_CTX")
  curl -fsS "${OLLAMA_URL}/api/generate" -d "$body" | python3 -c '
import json, sys
r = json.load(sys.stdin)
ns = 1e9
load = r.get("load_duration", 0) / ns
pe, pd = r.get("prompt_eval_count", 0), r.get("prompt_eval_duration", 0)
ge, gd = r.get("eval_count", 0), r.get("eval_duration", 0)
ptps = pe / (pd / ns) if pd else 0
gtps = ge / (gd / ns) if gd else 0
print(f"{load:.1f} {ptps:.0f} {gtps:.1f} {ge}")
'
}

unload() {
  curl -fsS "${OLLAMA_URL}/api/generate" -d "{\"model\": \"$1\", \"keep_alive\": 0}" >/dev/null || true
}

echo "Ollama $(curl -fsS "${OLLAMA_URL}/api/version" | python3 -c 'import json,sys; print(json.load(sys.stdin)["version"])') at ${OLLAMA_URL}, num_ctx=${NUM_CTX}"
echo
printf "| %-26s | %8s | %16s | %14s |\n" "Model" "Load (s)" "Prompt (tok/s)" "Gen (tok/s)"
printf "|%s|%s|%s|%s|\n" "----------------------------" "----------" "------------------" "----------------"
for m in "${MODELS[@]}"; do
  unload "$m"
  read -r load _ _ _ < <(run "$m")       # cold: load time
  read -r _ ptps gtps _ < <(run "$m")     # warm: speed
  printf "| %-26s | %8s | %16s | %14s |\n" "$m" "$load" "$ptps" "$gtps"
done

cat <<MSG

Paste this table, with your GPU, VRAM, RAM, OS and Ollama version, into an issue
("Improvement or new variant" > "Benchmark results").
MSG
