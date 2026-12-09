# Working within a local model's limits

The model runs locally with a 16k-token context window. Act accordingly:

- Read only the parts of large files you need (search first, then open the relevant range).
- Prefer targeted edits (replace a block) over rewriting whole files.
- Do not paste long command output back into the conversation; summarise it and quote the
  lines that matter.
- If the task needs more context than fits, say so and propose splitting it.
- Responses can be slow (the 30B model is partly offloaded to CPU). Do not retry a request
  just because it is slow.
