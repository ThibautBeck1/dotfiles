# MCP configs

- Never put raw keys in configs here. Use `${ENV_VAR}` placeholders and set the values in your shell env / keychain.
- Applies to both Claude Code (`.mcp.json` / `claude mcp add`) and Antigravity (`agy`) MCP configs.
- Validate JSON with `jq . <file>` before committing.
