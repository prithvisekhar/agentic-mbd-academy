# Architecture - Warm-up: RC Circuit

## Objective
Define the signal boundary, parameters, and solver assumptions for `rc_plant` before building blocks in Simulink.

- **Inputs:** `V_in` (V, scalar double, 0 V or 5 V step at $t = 0\,\text{s}$)
- **Outputs:** `V_c` (V, scalar double, capacitor voltage)
- **Parameters:** `R = 10e3` ($\Omega$), `C = 100e-6` ($\text{F}$), initial voltage `Vc0 = 0` ($\text{V}$)
- **Plant equation:** $\dot{V}_c = \frac{V_{\text{in}} - V_c}{RC}$
- **Solver:** Continuous fixed-step or variable-step (`ode45`, `MaxStep = 0.01 s`) for MIL; discrete fixed-step when preparing for hardware logging.

=== "Traditional"
    1. Sketch the block diagram: `Step (V_in)` → `Subtract (V_in - V_c)` → `Gain (1/(R*C))` → `Integrator (Vc0 = 0)` → `Out1 (V_c)` with feedback from `Integrator` output to the `-` port of `Subtract`.
    2. Document signal units, data types (`double`), and sample-time assumptions in `traditional/architecture.md`.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Propose a Simulink architecture for `rc_plant` implementing V_c' = (V_in - V_c)/(R*C). List blocks, signal names, units, and solver settings. Do not create the model yet."
    2. **Check for common agent pitfalls:** sign inversion on the `Subtract` block (`V_c - V_in` instead of `V_in - V_c`), missing feedback loop, or omitting `MaxStep` on a variable-step solver.

## Files
- **Starter:** [`traditional/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/00-warmup-rc-circuit/02-architecture/traditional/architecture.md) or [`agentic/architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/00-warmup-rc-circuit/02-architecture/agentic/architecture.md)
- **Solution** (open after your own attempt): [`architecture.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/00-warmup-rc-circuit/02-architecture/traditional/architecture.md)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Approve the signal interface and block topology before modelling.

## Validation evidence
Architecture review checklist and block-diagram sketch in `traditional/` or `agentic/`.

## Key learning
Locking signal names, units, and sign conventions in Phase 02 prevents silent wiring bugs in Phase 03.

## Resources
See [external sources](../../../common/resources/external-sources.md).
