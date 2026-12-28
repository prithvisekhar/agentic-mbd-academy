# Agent run log - 01 Motor control

| Item | Value |
|---|---|
| Date | 2026-12-28 |
| Agent | Claude (Claude Code subagent), one attempt, started with no repository access in its brief |
| MCP | Not used. MCP did not work in MATLAB Online; files were written without MATLAB and run by a second agent through the browser |
| MATLAB | MATLAB Online, R2026b Update 2 |
| Input | Phase prompts, requirements and function signatures only |
| Corrections needed | None to pass the tests; 1 after code review (see below) |
| Result | Both builders and scripts ran first time; 10/10 requirement tests passed (model 5, script 5). Settling time 1.24 s, overshoot 0 %, peak command 12 V |

## What the agent could not check
It had no MATLAB, so none of its files was run before the first test.

## Review points
- Its own estimate of settling time (1.5 to 1.8 s) was wrong; measured 1.2347 s (script) and 1.2373 s (model). Check numbers, not the agent's commentary. Design notes: notes.md.
- Human correction after review: the builder closed an open model of the same name without saving it. It now stops instead.
