# Modelling - Warm-up: RC Circuit

## Objective
Build the first-order RC plant model $\dot{V}_c = \frac{V_{\text{in}} - V_c}{RC}$ in Simulink (`rc_plant.slx`) and verify its step response visually against the analytical curve $V_c(t) = V_{\text{in}}(1 - e^{-t/RC})$.

=== "Traditional"
    1. Copy the starter model into `traditional/` (see Files below). It already has the `V_c` port and `R`, `C`, `V_in` in the model workspace.
    2. Add `Step` (`Time = 0`, `Before = 0`, `After = V_in`), `Subtract`, `Gain` (`1/(R*C)`), `Integrator` (`InitialCondition = 0`), and wire the output to `V_c`.
    3. Set `StopTime = 5`, and `MaxStep = 0.01`.
    4. Run the simulation and inspect `V_c` at $t = 1\,\text{s}$ ($\approx 3.16\,\text{V}$) and $t = 5\,\text{s}$ ($\approx 4.97\,\text{V}$).

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Build `rc_plant.slx` in `agentic/` implementing V_c' = (V_in - V_c)/(R*C) with R = 10e3, C = 100e-6, V_in = 5 V step at t = 0, and StopTime = 5 s. Make `V_c` the first root Outport and store `R`, `C` and `V_in` in the model workspace. Show me the block connections and plot V_c vs the analytical solution."
    2. **Check for common agent pitfalls:** agent hardcoding `0.1` instead of `1/(R*C)` (making parameter sweeps impossible) or forgetting to close/save the model cleanly.

## Files: pick the Simulink or the MATLAB option
Run these from the repository root. Use `agentic` in place of `traditional` for the agentic track.

**Simulink option** - draw the model. The starter has the ports and parameters only. The starter is saved in R2026b and does not open in older releases. If you have an older release, use the MATLAB option below or MATLAB Online.

```matlab
copyfile('examples/00-warmup-rc-circuit/03-modelling/starter/rc_plant.slx', 'examples/00-warmup-rc-circuit/03-modelling/traditional/')
open_system('examples/00-warmup-rc-circuit/03-modelling/traditional/rc_plant.slx')
```

**MATLAB option** - write the builder script. Copy the starter once:

```matlab
copyfile('examples/00-warmup-rc-circuit/03-modelling/starter/build_rc_plant.m', 'examples/00-warmup-rc-circuit/03-modelling/traditional/')
edit examples/00-warmup-rc-circuit/03-modelling/traditional/build_rc_plant.m
```

Complete the `TODO` steps, then build (and rebuild after each edit) and open the result:

```matlab
cd examples/00-warmup-rc-circuit/03-modelling/traditional
build_rc_plant
open_system('rc_plant')
cd ../../../..
```

!!! warning
    Run `copyfile` only once: it replaces your file without asking. The script also rewrites `rc_plant.slx` in its folder, so use one option per folder.

- **Starter:** [`starter/`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/main/examples/00-warmup-rc-circuit/03-modelling/starter)
- **Check your work:** see [MIL testing](../04-mil/README.md).
- **Solution** (open after your own attempt): [`rc_plant.slx` and `build_rc_plant.m`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/00-warmup-rc-circuit/03-modelling/solution)

## MATLAB-only simulation (no Simulink)
Solve the same equations in plain MATLAB and compare the curve with your model. Copy the starter once (copying again replaces your file without asking), then complete the `TODO` steps:

```matlab
copyfile('examples/00-warmup-rc-circuit/03-modelling/starter/simulate_rc.m', 'examples/00-warmup-rc-circuit/03-modelling/traditional/')
edit examples/00-warmup-rc-circuit/03-modelling/traditional/simulate_rc.m
```

- **Solution** (open after your own attempt): [`simulate_rc.m`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/00-warmup-rc-circuit/03-modelling/solution)
- **Agent attempt:** one recorded run, without MCP, with its model, scripts and run log: [`solution/agentic`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/00-warmup-rc-circuit/03-modelling/solution/agentic)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Inspect the model diagram and step-response plot before moving to Phase 04.

## Validation evidence
Saved `rc_plant.slx` + response vs analytical curve plot.

## Key learning
Parameterising `R` and `C` rather than hardcoding `1/(RC)` keeps the model reusable for component-tolerance sweeps and hardware calibration.

## Resources
See [external sources](../../../common/resources/external-sources.md).
