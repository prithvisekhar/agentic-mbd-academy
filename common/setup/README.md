# Setup

## Traditional track
- MATLAB + Simulink (release: see `versions.md`, CI verified on `R2026b`)
- Core toolboxes: Stateflow, Control System Toolbox, Simulink Test
- Simulink Support Package for Arduino Hardware (for HIL)
- Run `check_toolboxes.m` in MATLAB to verify your local environment

## No licence? MATLAB Online (basic)
The free tier runs the MIL tests for examples 00 and 01 (checked `2026-12-27` on `R2026b`). Clone `main` to do the exercises:

```matlab
gitclone("https://github.com/prithvisekhar/agentic-mbd-academy");  % or your fork
cd agentic-mbd-academy
buildtool test   % MIL tests show as skipped until you set MODEL_DIR
```

To run the finished solutions, clone the other branch (`Branch` needs R2026a or later):

```matlab
gitclone("https://github.com/prithvisekhar/agentic-mbd-academy", "mbd-solution", Branch="solution");
cd mbd-solution
buildtool test
```

- It has no Stateflow or Simulink Test, so `check_toolboxes.m` reports them as `MISSING`. The current tests do not use them.
- [Limits](https://www.mathworks.com/products/matlab-online/matlab-online-versions.html): 20 hours a month, and a 15-minute idle timeout.
- **Agentic track: plan on a local MATLAB.** MCP did not work in our MATLAB Online test: `shareMATLABSession` was not available, and the Linux MCP server was killed when it started serving. We found no official documentation of MCP support there.
- Not for hardware (HIL) steps.

## Agentic track
- An MCP-compatible coding agent: **Claude Code / Desktop**, **GitHub Copilot (VS Code / CLI)**, **Cursor**, **Gemini CLI**, or **OpenAI Codex**
- Official MathWorks MCP & Agentic repositories (verified `2026-12-18`):
  - **Unified installer:** [`matlab/agentic-toolkit-installer`](https://github.com/matlab/agentic-toolkit-installer) (installs MATLAB MCP Server, MATLAB Agentic Toolkit, and Simulink Agentic Toolkit)
  - **MATLAB MCP Server:** [`matlab/matlab-mcp-server`](https://github.com/matlab/matlab-mcp-server)
  - **Simulink Agentic Toolkit:** [`matlab/simulink-agentic-toolkit`](https://github.com/matlab/simulink-agentic-toolkit)
- Follow the official setup instructions in those repositories rather than third-party blog snippets.
- Record the exact versions you installed in `learner/learning-journal.md`.
