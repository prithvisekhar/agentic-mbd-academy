# Architecture - 03 Battery Thermal Management

## Objective
Fix the signals, modes, parameters and solver before modelling.

- Inputs: ambient `T_amb` (degC), load `q_load` (W), sensor fault time `t_fault` (s)
- Outputs, in order: `T` (degC), `mode` (0 Off, 1 Cooling, 2 Heating, 3 Fault)
- Thermal mass: `5000 T' = q_heat - q_cool + q_load - 5 (T - T_amb)`
- Heater 200 W; cooler 300 W
- Cooling on above 35 degC, off below 30; heating on below 10, off above 15
- Fault latches; from `t_fault` the sensor reads 150 degC
- Solver: fixed step 1 s


=== "Traditional"
    Fill in `traditional/architecture.md`.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Propose signals, states, modes and solver settings for these requirements. Wait for my approval."

## Files
- **Starter:** [`traditional/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/03-battery-thermal-mgmt/02-architecture/traditional/architecture.md) or [`agentic/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/03-battery-thermal-mgmt/02-architecture/agentic/architecture.md)
- **Solution** (open after your own attempt): [`architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/03-battery-thermal-mgmt/02-architecture/traditional/architecture.md)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm the output order, because the tests depend on it.

## Validation evidence
Completed architecture note.

## Key learning
Agree the interface first; then tests and models can be written independently.

## Resources
See [external sources](../../../common/resources/external-sources.md).
