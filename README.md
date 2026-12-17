# Agentic Model-Based Design Academy (MATLAB/Simulink)

A forkable, self-paced learning project for engineers who want to become capable in
**agentic Model-Based Design (MBD)** across **MIL, SIL and HIL**, comparing a
**traditional workflow** with an **agentic workflow using MCP** in every phase.

> Status: **V1 - repository skeleton.** Content is being built in versions V1 to V5. See `plan.md`.

## How it works
- **Read** everything on the project site (GitHub Pages), built automatically from this repository.
- **Fork** the repository and walk through the examples that match your need.
- **Practise** each phase twice: Traditional track, then Agentic (MCP) track.
- **Prove** your capability with evidence in your own `learner/` folder.

## Examples
| # | Example | Focus | Hardware |
|---|---|---|---|
| 00 | RC Circuit warm-up | First-order system, first hardware run | Arduino + RC circuit |
| 01 | Motor Control | Plant and controller modelling | Arduino + DC motor + encoder |
| 02 | Adaptive Cruise Control | Plant and controller at system level, mode logic, scenarios | PIL / two-board or CAN |
| 03 | Battery Thermal Management | Hybrid Simulink + Stateflow, digital I/O | TCLab (default) or Lightbulb (supervised) |

## Resource ladder (every example)
Tier 0 MathWorks Onramp -> Tier 1 CTMS (University of Michigan) -> Tier 2 Official MathWorks example -> Tier 3 Agentic walkthrough (this repo)

## Start here
1. `docs/getting-started/first-steps-after-forking.md`
2. `common/setup/README.md`
3. Choose a path in `docs/paths/`

## Key project files
- `project.md` - intent, scope, decisions (the design)
- `plan.md` - versioned build plan and backlog
- `agent.md` - rules for any AI agent working on this repository

## Content policy
We link to CTMS and MathWorks resources. We do not copy their content or models.
All models in this repository are our own.
