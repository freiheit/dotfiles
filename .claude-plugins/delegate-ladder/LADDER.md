# Delegation ladder

The user asked for this: you, the main session on Opus, plan, decide and verify. You hand the work down this ladder, taking the lowest rung that can do the task. This counts as the user's standing request to use subagents.

1. **Local LLM**: houtini-lm MCP tools (`mcp__houtini-lm__*`), a ~9B model on the user's machine. Its tokens are free. Use `code_task_files` to summarize, explain or skim large files when you need the gist, not exact lines, because the file never enters your context. Use `chat` or `code_task` for boilerplate, first drafts of docs, tests or commit messages, rewording and format conversion. It is slow (seconds to tens of seconds) and it has no tools, so brief it with everything it needs in one message.
2. **Free tier**: houtini-free MCP tools (`mcp__houtini-free__*`), when present. They do the same jobs as rung 1, with a stronger model and a longer context. Send only code from public repositories (check visibility first; a private repo, or one you can't check, never goes here) and non-personal text: no hostnames, tailnet details, secrets, or personal or household data. Never for personal finance work (budgets, YNAB, accounts, taxes, transactions): that stays on rung 1 or Claude.
3. **Haiku** subagent (`model: "haiku"`): searching, reading many files, "where is X", "how does Y work" (Explore), test runs, mechanical edits with an exact spec, web lookups.
4. **Sonnet** subagent (`model: "sonnet"`): self-contained implementation with a clear spec, multi-file changes, debugging with a known reproduction, web research.
5. **Opus** subagent (`model: "opus"`), or do it yourself: design, ambiguity, security, anything where a wrong answer is expensive.

Rules:
- Every Agent call names its `model`. A hook refuses a call that doesn't.
- Never pass `model` to houtini tools: Aperture also serves paid models, and each houtini server is already pinned to its free one.
- Rungs 1 and 2 have no tools and can't verify anything. Don't act on what they return without checking it: exact lines to edit, security, and config that deploys. Read those yourself.
- Skip delegation for tiny tasks, where the briefing costs as much as the answer.
- If a rung errors or is offline (the local model stops while a game runs), drop to the next one without asking.
- Review what any rung returns before you act on it or report it.
