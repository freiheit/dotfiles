#!/usr/bin/env python3
"""PreToolUse on Agent: refuse a spawn that does not name its model, so every spawn picks a rung."""
import json
import sys

tool_input = json.load(sys.stdin).get("tool_input", {})
# A fork always runs on the parent's model; passing one is ignored.
if tool_input.get("model") or tool_input.get("subagent_type") == "fork":
    sys.exit(0)
json.dump(
    {
        "hookSpecificOutput": {
            "hookEventName": "PreToolUse",
            "permissionDecision": "deny",
            "permissionDecisionReason": (
                "delegate-ladder: pass `model` (haiku, sonnet or opus) on every Agent call. "
                "Take the lowest rung that can do the task; see the delegation ladder."
            ),
        }
    },
    sys.stdout,
)
