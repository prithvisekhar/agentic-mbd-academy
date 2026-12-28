# Agent run log - 02 Adaptive cruise control

| Item | Value |
|---|---|
| Date | 2026-12-28 |
| Agent | Claude (Claude Code subagent), one attempt, started with no repository access in its brief |
| MCP | Not used. Files were written without MATLAB and run by a second agent through the browser |
| MATLAB | MATLAB Online, R2026b |
| Input | Design numbers, requirements and function signatures only |
| Corrections needed | None to pass the tests; 1 after review (see below) |
| Result | Both builders ran first time; 10/10 requirement tests passed (model 5, script 5) |

## Review points
- Human correction: the builder closed an open model of the same name without saving it. It now stops instead.
- It built the plant with continuous integrators; the reference uses discrete ones. Design notes (both examples): notes.md.
