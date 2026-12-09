# Superpowers

[Superpowers](https://github.com/obra/superpowers) by Jesse Vincent (MIT) is a library of
agent "skills": brainstorming, writing plans, executing plans, test-driven development,
systematic debugging, verification before completion, and more. It is written for agents
that support skills or plugins natively (Claude Code, Codex).

Cline does not load Superpowers skills directly. This repo does **not** copy any Superpowers
files. Instead, [`.clinerules/01-workflow.md`](../.clinerules/01-workflow.md) applies the same
ideas in a short form that fits a 16k context window:

| Superpowers skill | Where the idea shows up here |
|---|---|
| writing-plans / executing-plans | Plan mode / Act mode sections |
| test-driven-development | "write or update a test before fixing a bug" |
| verification-before-completion | "never claim something works without having run it" |
| brainstorming | "ask one concrete question instead of picking an interpretation" |

## Using the real thing

If you want the full skills in Cline, put a skill's `SKILL.md` into your project's
`.clinerules/` folder (Cline reads every Markdown file there), or into a Cline workflow.
Keep the Superpowers MIT license notice with any file you copy, and keep in mind that each
rule file is sent with every request, so a local model with a small context window can only
afford a few.
