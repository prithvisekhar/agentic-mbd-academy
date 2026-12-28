# Architecture - 02 Adaptive Cruise Control

## Objective
Fix the signals, modes, parameters and solver before modelling.

- Inputs: set speed `v_set` (m/s), lead speed `v_lead` (m/s)
- Outputs, in order: `v` (m/s), `gap` (m), `a_cmd` (m/s^2)
- Actuator: `a' = (a_cmd - a) / 0.5`; vehicle: `v' = a`; `gap' = v_lead - v`
- Speed mode: `a_cmd = 0.4 (v_set - v)`
- Spacing mode: `a_cmd = 0.1 (gap - (5 + 1.5 v)) + 0.6 (v_lead - v)`
- Enter spacing when its command is the lower one; leave when it is higher by 0.2 m/s^2
- Solver: fixed step 0.01 s


=== "Traditional"
    Fill in `traditional/architecture.md`.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Propose signals, states, modes and solver settings for these requirements. Wait for my approval."

## Files
- **Starter:** [`traditional/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/02-adaptive-cruise-control/02-architecture/traditional/architecture.md) or [`agentic/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/02-adaptive-cruise-control/02-architecture/agentic/architecture.md)
- **Solution** (open after your own attempt): [`architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/02-adaptive-cruise-control/02-architecture/traditional/architecture.md)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm the output order, because the tests depend on it.

## Validation evidence
Completed architecture note.

## Key learning
Agree the interface first; then tests and models can be written independently.

## Resources
See [external sources](../../../common/resources/external-sources.md).
