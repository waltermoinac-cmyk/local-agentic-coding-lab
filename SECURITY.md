# Security policy

## Scope

This repository holds configuration, agent rules, documentation and one install script.
Security issues in scope include:

- a setting or instruction here that exposes Ollama, the agent or the user's files more than
  the documentation says (for example, network exposure or auto-approve permissions);
- an agent rule that can be used to get Cline to run destructive commands without asking;
- a problem in `scripts/install.sh`;
- a secret or personal data committed to this repository by mistake.

Vulnerabilities in Continue, Cline, Ollama or the models themselves should be reported to those
projects directly.

## Reporting

Please **do not open a public issue**. Report privately through GitHub:
**Security → Report a vulnerability** on this repository.

Include what is affected, how to reproduce it and what impact you expect. You can expect a
first reply within 7 days.

## Supported versions

Only the latest commit on `main` is maintained.

## If you find a leaked secret

Report it privately as above, without copying the secret into the report. Then rotate it: a
secret pushed to a public repository must be treated as compromised, even after it is removed.
