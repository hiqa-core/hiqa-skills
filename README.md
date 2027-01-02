# HiQA Skills

Official **optional** agent skills for [HiQA](https://app.hiqa.ru) - hypothesis testing, test case library management, executable Web/API checks, and proactive Product Pillars via CodeMode MCP.

> **Optional helper:** `HiQA CodeMode MCP` works out of the box once connected to `POST https://app.hiqa.ru/mcp` with `Authorization: Bearer hiqa_agt_<token>`. Installing the `hiqa` skill (`v0.6.0`) gives coding agents a concise checklist for maintaining Product Pillars, ingesting CI/CD test reports, managing multi-repo release gates, and authoring `api-check/1` v2 checks directly during development.

## Connect the MCP Server

1. Open your project on [app.hiqa.ru](https://app.hiqa.ru), create an agent in project `Agents` settings (`viewer`, `runner`, `editor`, or `verifier`), and mint a project-scoped `hiqa_agt_*` token.
2. Add the HTTP MCP configuration to a **workspace-scoped** client file and add that file to `.gitignore` because `hiqa_agt_*` is bound to a single project (`.mcp.json` for Claude Code / VS Code, `.cursor/mcp.json` for Cursor, `.agents/mcp_config.json` for Antigravity, `.devin/mcp_config.local.json` for Windsurf / Devin Desktop; Codex uses `.codex/config.toml`).

```json
{
  "mcpServers": {
    "hiqa": {
      "type": "http",
      "url": "https://app.hiqa.ru/mcp",
      "headers": {
        "Authorization": "Bearer hiqa_agt_<token>"
      }
    }
  }
}
```

## Install (Optional)

### Global install — recommended default (once per machine)

```bash
npx skills add hiqa-core/hiqa-skills -g
```

### Project / team repository install

Commit `skills-lock.json` (no secrets inside) so teammates restore the skill with `npx skills install`:

```bash
npx skills add hiqa-core/hiqa-skills
```

Keep `hiqa_agt_*` tokens out of Git — store tokens only in your local gitignored workspace MCP config:

```gitignore
.agents/mcp_config.json
.mcp.json
.cursor/mcp.json
.devin/mcp_config.local.json
.codex/config.toml
```

## Update

New `HiQA MCP` operations appear on the server automatically. When HiQA workflow guidance changes (check `metadata.version` in `SKILL.md`, currently `0.6.0`), update in one command:

```bash
# Global install (default)
npx skills update hiqa -g

# Project / team repository install
npx skills update hiqa
```
