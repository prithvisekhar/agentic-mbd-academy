# 03 Battery Thermal Management

**Focus:** Hybrid Simulink + Stateflow with digital I/O

**Why this example:** Continuous thermal dynamics with discrete modes, hysteresis and faults; digital ports make the hardware interface visible.

| Item | Detail |
|---|---|
| Tier 0 Onramp | Stateflow Onramp, Simscape Onramp, Simscape Battery Onramp (optional) |
| Tier 1 | CTMS Lightbulb temperature control (optional, supervised) + TCLab (default hardware) |
| Tier 2 | MathWorks Coolant Control example; EV Battery Thermal Management example |
| Tier 3 | Agentic walkthrough (this folder) |
| HIL | TCLab (DC, default) or Lightbulb rig (AC, supervised only) |
| Toolboxes | Core; Simscape and Simscape Battery optional |
| Time estimate | TODO(verify) after pilot |

## Phases
- [Requirements](01-requirements/README.md)
- [Architecture](02-architecture/README.md)
- [Modelling](03-modelling/README.md)
- [MIL testing](04-mil/README.md)
- [Code generation](05-codegen/README.md)
- [SIL testing](06-sil/README.md)
- [Static analysis](07-static-analysis/README.md)
- [HIL testing](08-hil/README.md)
- [Evidence pack](09-evidence-pack/README.md)

Status: V1 skeleton. See `plan.md`.
