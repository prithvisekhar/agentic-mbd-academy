# Modelling - 02 Adaptive Cruise Control

## Objective
Build `acc_follow.slx` and `simulate_acc.m` to meet the requirements from phase 01.

=== "Traditional"
    Work through one of the options under Files, then simulate and inspect the signals.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Build `acc_follow.slx` in `agentic/` from my requirements and architecture. Show me the block connections and plot the outputs."
    2. **Check for common agent pitfalls:** choosing the mode with no hysteresis, or limiting only the reported command and not the vehicle.

## Files: pick the Simulink or the MATLAB option
Run these from the repository root. Use `agentic` in place of `traditional` for the agentic track. Copy each starter once: copying again replaces your file without asking.

**Simulink option** - draw the model. The starter has the ports and scenario inputs only.

```matlab
copyfile('examples/02-adaptive-cruise-control/03-modelling/starter/acc_follow.slx', 'examples/02-adaptive-cruise-control/03-modelling/traditional/')
open_system('examples/02-adaptive-cruise-control/03-modelling/traditional/acc_follow.slx')
```

**Builder script option** - complete the `TODO` steps, then run it.

```matlab
copyfile('examples/02-adaptive-cruise-control/03-modelling/starter/build_acc_follow.m', 'examples/02-adaptive-cruise-control/03-modelling/traditional/')
edit examples/02-adaptive-cruise-control/03-modelling/traditional/build_acc_follow.m
```

```matlab
cd examples/02-adaptive-cruise-control/03-modelling/traditional
build_acc_follow
open_system('acc_follow')
cd ../../../..
```

**MATLAB-only simulation** (no Simulink):

```matlab
copyfile('examples/02-adaptive-cruise-control/03-modelling/starter/simulate_acc.m', 'examples/02-adaptive-cruise-control/03-modelling/traditional/')
edit examples/02-adaptive-cruise-control/03-modelling/traditional/simulate_acc.m
```

The mode logic uses a **MATLAB Function block**, so that it runs without Stateflow.

- **Starter:** [`starter/`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/main/examples/02-adaptive-cruise-control/03-modelling/starter)
- **Check your work:** see [MIL testing](../04-mil/README.md).
- **Solution** (open after your own attempt): [`solution/`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/02-adaptive-cruise-control/03-modelling/solution)
- **Agent attempt:** one recorded run, without MCP, with its run log: [`solution/agentic`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/02-adaptive-cruise-control/03-modelling/solution/agentic)

## Exercise: Stateflow chart
Replace the mode logic in your finished model with a Stateflow chart: states `Speed` and `Spacing`. This needs a Stateflow licence, which MATLAB Online free does not include.

```matlab
mkdir('examples/02-adaptive-cruise-control/03-modelling/traditional/stateflow')
copyfile('examples/02-adaptive-cruise-control/03-modelling/traditional/acc_follow.slx', 'examples/02-adaptive-cruise-control/03-modelling/traditional/stateflow/')
open_system('examples/02-adaptive-cruise-control/03-modelling/traditional/stateflow/acc_follow.slx')
```

Replace the `Mode logic` and `Previous mode` blocks with the chart, keeping the same hysteresis and limits. Then check it from the repository root:

```matlab
setenv('MODEL_DIR', fullfile(pwd, 'examples', '02-adaptive-cruise-control', '03-modelling', 'traditional', 'stateflow'))
runtests('tests/StateflowTest.m')
setenv('MODEL_DIR', '')
```

- One state per mode. Decide the first mode on the default transition, not one step late.
- **Solution** (open after your own attempt): [`solution/stateflow`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/02-adaptive-cruise-control/03-modelling/solution/stateflow)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Inspect the mode logic and the plots.

## Validation evidence
Saved model and response plots.

## Key learning
Mode switching needs hysteresis, and tests must exercise every mode.

## Resources
See [external sources](../../../common/resources/external-sources.md).
