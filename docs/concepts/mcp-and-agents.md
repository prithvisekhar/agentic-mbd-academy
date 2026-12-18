# MCP and agents in MBD

- **MCP (Model Context Protocol):** An open standard that connects AI coding agents (Claude Code/Desktop, GitHub Copilot/VS Code, Cursor, Gemini CLI, OpenAI Codex) to live MATLAB and Simulink sessions.
- **MATLAB MCP Server** ([`matlab/matlab-mcp-server`](https://github.com/matlab/matlab-mcp-server)): Bridges your agent to a local MATLAB installation with core tools:
  - `evaluate_matlab_code` & `run_matlab_file` — execute scripts and inspect outputs
  - `check_matlab_code` — run MATLAB Code Analyzer static checks
  - `run_matlab_test_file` — execute `matlab.unittest` / Simulink Test suites
  - `detect_matlab_toolboxes` — verify installed toolboxes before proposing solutions
- **Simulink Agentic Toolkit** ([`matlab/simulink-agentic-toolkit`](https://github.com/matlab/simulink-agentic-toolkit)): Adds Simulink-specific MCP tools and domain skills so agents can inspect and edit `.slx` models without hallucinating block APIs:
  - `model_overview` & `model_read` — inspect hierarchy, blocks, and signal connections
  - `model_query_params` & `model_resolve_params` — inspect and resolve workspace parameters
  - `model_edit` — apply targeted block/line changes
  - `model_check` & `model_test` — run model checks and simulation tests
- **Your role (Human-in-the-Loop):** Set the requirement, require a read-only inspection (`model_overview` / `model_read`) before edits, approve every architectural or model change, and verify test evidence.
