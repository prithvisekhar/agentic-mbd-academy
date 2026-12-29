# Agentic Model-Based Design Academy (MATLAB/Simulink)

[![MIL tests](https://github.com/prithvisekhar/agentic-mbd-academy/actions/workflows/mil-tests.yml/badge.svg)](https://github.com/prithvisekhar/agentic-mbd-academy/actions/workflows/mil-tests.yml)
[![Build and publish docs](https://github.com/prithvisekhar/agentic-mbd-academy/actions/workflows/docs.yml/badge.svg)](https://github.com/prithvisekhar/agentic-mbd-academy/actions/workflows/docs.yml)
[![License: CC BY 4.0](https://img.shields.io/badge/License-CC%20BY%204.0-lightgrey.svg)](LICENSE)

**Read the Academy site:** [https://prithvisekhar.github.io/agentic-mbd-academy/](https://prithvisekhar.github.io/agentic-mbd-academy/)

A forkable, self-paced learning project for engineers building capability in **agentic Model-Based Design (MBD)** across **MIL, SIL, PIL, and HIL**—comparing a **Traditional Simulink workflow** side by side with an **Agentic workflow using MCP** in every phase.

> **Available today: examples 00 to 03, phases 01-04 (requirements to MIL). Example 01 also has draft phases 05-09 (code generation, SIL and HIL untested). Everything else is planned.**

---

## How it works
1. **Read** the walkthroughs on the [published Academy site](https://prithvisekhar.github.io/agentic-mbd-academy/) (auto-built from `docs/` and `examples/` on every push to `main`).
2. **Fork** this repository and follow [First steps after forking](docs/getting-started/first-steps-after-forking.md).
3. **Set up** your MATLAB/Simulink environment and MCP client in [Setup](common/setup/README.md).
4. **Practise** each phase twice: **Traditional** first, then **Agentic (MCP)**—always keeping a human approval gate at the end of every phase.
5. **Prove** your capability with plots, test reports, and comparison logs in `learner/`.

---

## Branches
| Branch | What it holds |
|---|---|
| `main` | Exercises: starter models, script skeletons and blank templates. The site is built from it |
| [`solution`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution) | The same repository with the answers for examples 00 to 03, phases 01-04 |

---

## Start here
- [First steps after forking](docs/getting-started/first-steps-after-forking.md)
- [Environment & MCP setup](common/setup/README.md) ([pinned versions](common/setup/versions.md))
- [MBD & the V-model (MIL / SIL / PIL / HIL)](docs/concepts/mbd-and-v-model.md)
- [MCP and agents in MBD](docs/concepts/mcp-and-agents.md)
- Choose a learning path: [Fresher](docs/paths/fresher.md) · [Controls Engineer](docs/paths/controls-engineer.md) · [Test / V&V](docs/paths/test-engineer.md) · [HIL Engineer](docs/paths/hil-engineer.md) · [Consultant / Architect](docs/paths/consultant.md)

---

## Examples
Every example follows the same 10-folder structure (`00-overview` through `09-evidence-pack` + `hardware/`):

| # | Example | Focus | Hardware | Status |
|---|---|---|---|---|
| 00 | [RC Circuit warm-up](examples/00-warmup-rc-circuit/README.md) | First-order system, first hardware run | Arduino + RC circuit | Phases 01–04 + MIL CI live |
| 01 | [Motor Control](examples/01-motor-control/README.md) | DC motor plant + PID speed control | Arduino + DC motor + encoder | Phases 01–04 + MIL CI live |
| 02 | [Adaptive Cruise Control](examples/02-adaptive-cruise-control/README.md) | System-level mode logic, scenarios | PIL / two-board or CAN | Skeleton (V3) |
| 03 | [Battery Thermal Management](examples/03-battery-thermal-mgmt/README.md) | Hybrid Simulink + Stateflow, digital I/O | TCLab | Skeleton (V4) |

Run the tests locally (on `main`, MIL tests are skipped until you set `MODEL_DIR`):
```matlab
buildtool test
```

---

## Resource ladder (every example)
`Tier 0` MathWorks Onramp → `Tier 1` CTMS (University of Michigan) → `Tier 2` Official MathWorks example → `Tier 3` Agentic walkthrough (this repo)

---

## Key project files & policy
- [project.md](project.md) — intent, scope, and design decisions
- [plan.md](plan.md) — versioned build plan (V1–V5) and backlog
- [agent.md](agent.md) — rules for any AI agent working on this repository
- **Licence:** [CC BY 4.0](LICENSE) for this repository's content. Third-party CTMS and MathWorks resources are linked, never copied.
