# Modelling - 03 Battery Thermal Management

## Objective
Build `btms_control.slx` and `simulate_btms.m` to meet the requirements from phase 01.

=== "Traditional"
    Work through one of the options under Files, then simulate and inspect the signals.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Build `btms_control.slx` in `agentic/` from my requirements and architecture. Show me the block connections and plot the outputs."
    2. **Check for common agent pitfalls:** one threshold with no hysteresis, or a Fault mode that clears by itself.

## Files: pick the Simulink or the MATLAB option
Run these from the repository root. Use `agentic` in place of `traditional` for the agentic track. Copy each starter once: copying again replaces your file without asking.

**Simulink option** - draw the model. The starter has the ports and scenario inputs only.

```matlab
copyfile('examples/03-battery-thermal-mgmt/03-modelling/starter/btms_control.slx', 'examples/03-battery-thermal-mgmt/03-modelling/traditional/')
open_system('examples/03-battery-thermal-mgmt/03-modelling/traditional/btms_control.slx')
```

**Builder script option** - complete the `TODO` steps, then run it.

```matlab
copyfile('examples/03-battery-thermal-mgmt/03-modelling/starter/build_btms_control.m', 'examples/03-battery-thermal-mgmt/03-modelling/traditional/')
edit examples/03-battery-thermal-mgmt/03-modelling/traditional/build_btms_control.m
```

```matlab
cd examples/03-battery-thermal-mgmt/03-modelling/traditional
build_btms_control
open_system('btms_control')
cd ../../../..
```

**MATLAB-only simulation** (no Simulink):

```matlab
copyfile('examples/03-battery-thermal-mgmt/03-modelling/starter/simulate_btms.m', 'examples/03-battery-thermal-mgmt/03-modelling/traditional/')
edit examples/03-battery-thermal-mgmt/03-modelling/traditional/simulate_btms.m
```

The mode logic uses a **MATLAB Function block**, so that it runs without Stateflow.

- **Starter:** [`starter/`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/main/examples/03-battery-thermal-mgmt/03-modelling/starter)
- **Check your work:** see [MIL testing](../04-mil/README.md).
- **Solution** (open after your own attempt): [`solution/`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/03-battery-thermal-mgmt/03-modelling/solution)
- **Agent attempt:** one recorded run, without MCP, with its run log: [`solution/agentic`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/03-battery-thermal-mgmt/03-modelling/solution/agentic)

## Exercise: Stateflow chart
Replace the mode logic in your finished model with a Stateflow chart: states `Off`, `Cooling`, `Heating` and `Fault`. This needs a Stateflow licence, which MATLAB Online free does not include.

```matlab
mkdir('examples/03-battery-thermal-mgmt/03-modelling/traditional/stateflow')
copyfile('examples/03-battery-thermal-mgmt/03-modelling/traditional/btms_control.slx', 'examples/03-battery-thermal-mgmt/03-modelling/traditional/stateflow/')
open_system('examples/03-battery-thermal-mgmt/03-modelling/traditional/stateflow/btms_control.slx')
```

Replace the `Modes` and `Previous mode` blocks with the chart, keeping the same thresholds; keep `Heat flow`. Then check it from the repository root:

```matlab
setenv('MODEL_DIR', fullfile(pwd, 'examples', '03-battery-thermal-mgmt', '03-modelling', 'traditional', 'stateflow'))
runtests('tests/StateflowTest.m')
setenv('MODEL_DIR', '')
```

- One state per mode. Decide the first mode on the default transition, not one step late.
- **Solution** (open after your own attempt): [`solution/stateflow`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/03-battery-thermal-mgmt/03-modelling/solution/stateflow)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Inspect the mode logic and the plots.

## Validation evidence
Saved model and response plots.

## Key learning
Mode switching needs hysteresis, and tests must exercise every mode.

## Resources
See [external sources](../../../common/resources/external-sources.md).
