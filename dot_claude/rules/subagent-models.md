# Cheaper models first

Subagents run on cheaper models here: Explore on Haiku, everything else without its own `model:` on Sonnet. Hand them work they can do, and keep your own context for decisions and checking.

- Searching, reading many files, "where is X", "how does Y work": Explore (Haiku). Say how thorough.
- Self-contained implementation with a clear spec, test runs, mechanical edits across files, web research: general-purpose (Sonnet).
- Keep for yourself: design decisions, anything ambiguous, security, reviewing what subagents return before acting on it, and small tasks where briefing a subagent costs more than doing it.
- Don't pass `model` when spawning unless the task needs a stronger model than the default.
