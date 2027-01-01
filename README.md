# Homebrew tap of Framers Lab

[GUARDS.md](https://www.guards.md/) is an open format for AI agent guardrails: one file in your repository lists the files an AI agent may not open.

```bash
brew install framerslab/tap/guards-md
```

This installs two programs. `guards-md` checks a `GUARDS.md` for mistakes and takes keys and passwords out of text. `mcp-guards` stands in front of an MCP server.

Neither sets up a coding agent. For Claude Code, Codex, OpenCode and others, run this at the top of your repository (it needs Node 18 or newer):

```bash
npx guards-md@latest init --hooks
```

Apache-2.0. The code is in [framerslab/guards.md](https://github.com/framerslab/guards.md).
