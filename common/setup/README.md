# Setup

## Traditional track
- MATLAB + Simulink (release: see `versions.md`, CI verified on `R2026b`)
- Core toolboxes: Stateflow, Control System Toolbox, Simulink Test
- Simulink Support Package for Arduino Hardware (for HIL)
- Run `check_toolboxes.m` in MATLAB to verify your local environment

## Agentic track
- An MCP-compatible coding agent: **Claude Code / Desktop**, **GitHub Copilot (VS Code / CLI)**, **Cursor**, **Gemini CLI**, or **OpenAI Codex**
- Official MathWorks MCP & Agentic repositories (verified `2026-12-18`):
  - **Unified installer:** [`matlab/agentic-toolkit-installer`](https://github.com/matlab/agentic-toolkit-installer) (installs MATLAB MCP Server, MATLAB Agentic Toolkit, and Simulink Agentic Toolkit)
  - **MATLAB MCP Server:** [`matlab/matlab-mcp-server`](https://github.com/matlab/matlab-mcp-server)
  - **Simulink Agentic Toolkit:** [`matlab/simulink-agentic-toolkit`](https://github.com/matlab/simulink-agentic-toolkit)
- Follow the official setup instructions in those repositories rather than third-party blog snippets.
- Record the exact versions you installed in `learner/learning-journal.md`.
