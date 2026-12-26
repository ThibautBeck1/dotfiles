# agent-dotfiles — editing guardrails

- Never commit secrets, tokens, API keys or `.env` files. MCP configs use `${ENV_VAR}` placeholders.
- Validate before committing: JSON parses (`jq . file.json`), Markdown frontmatter is valid YAML, shell scripts pass `bash -n`.
- Never auto-rebase, reset or stash a dirty working tree. Sync is `--ff-only` and only when clean.
- Keep changes small; this repo is symlinked into live agent configs on every machine.
