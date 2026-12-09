# Workflow

Work in two phases and do not skip the first one.

## Plan mode
- Read the files involved before proposing anything. Do not guess at APIs or file layouts.
- Write a short numbered plan: which files change, what each change is, how it will be verified.
- If the request is ambiguous, ask one concrete question instead of picking an interpretation.
- Keep plans small. If a plan has more than ~6 steps, split the task and say so.

## Act mode
- Follow the approved plan step by step. If reality differs from the plan, stop and say what changed.
- One logical change per step. Run the relevant test or command after each step.
- Write or update a test before fixing a bug when the project has tests (red, then green).
- Never claim something works without having run it. Report the actual command and its output.

## Finishing
- Summarise what changed, what was verified and what was not.
- Do not commit, push or open pull requests unless explicitly asked.
