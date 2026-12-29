# Comparison log analysis - 01 Motor control

**A Traditional vs Agentic comparison is not possible yet:** no timed manual run has been recorded.

| Item | Agent run (2026-12-28) | Manual (traditional) run |
|---|---|---|
| Requirement tests on first attempt | 10/10 passed | not recorded |
| Human corrections | 1, after code review: the builder discarded unsaved work | not recorded |
| Agent claims found wrong | settling time estimated 1.5 to 1.8 s; measured 1.24 s | - |
| Time and iterations | not recorded | not recorded |
| MCP | not used | - |

One agent run says nothing about how often an agent succeeds. The reference answers were also written with AI help, so they are not a manual baseline.

To complete this: have a learner do phases 01-04 by hand, record `common/templates/comparison-log-template.md`, and repeat the agent run with MCP.
