# 02 Adaptive Cruise Control

**Focus:** System-level plant and controller with mode logic and scenarios

**Why this example:** Moves from cruise control to ACC: speed vs spacing modes, requirements traceability and scenario testing.

| Item | Detail |
|---|---|
| Tier 0 Onramp | Control Design Onramp, Stateflow Onramp |
| Tier 1 | CTMS Cruise Control (model only, no hardware) |
| Tier 2 | MathWorks ACC Using MPC; ACC with Sensor Fusion |
| Tier 3 | Agentic walkthrough (this folder) |
| HIL | PIL on Arduino or Raspberry Pi; two-board or CAN-based setup |
| Toolboxes | Core; MPC Toolbox and Automated Driving Toolbox optional |
| Time estimate | TODO(verify) after pilot |

## Phases
- [Requirements](01-requirements/README.md)
- [Architecture](02-architecture/README.md)
- [Modelling](03-modelling/README.md) ([cruise control warm-up](03-modelling/cruise-control.md))
- [MIL testing](04-mil/README.md)
- [Code generation](05-codegen/README.md)
- [SIL testing](06-sil/README.md)
- [Static analysis](07-static-analysis/README.md)
- [HIL testing](08-hil/README.md)
- [Evidence pack](09-evidence-pack/README.md)

Status: V1 skeleton. See `plan.md`.
