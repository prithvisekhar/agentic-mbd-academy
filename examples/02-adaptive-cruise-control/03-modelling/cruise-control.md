# Cruise control rebuild - 02 warm-up

## Objective
Build your own cruise control before adding a lead vehicle. The idea comes from the CTMS Cruise Control page (see [external sources](../../../common/resources/external-sources.md)); write your own model, do not copy theirs.

| Item | Value (a learning model) |
|---|---|
| Vehicle | `m * dv/dt = F - b * v`, `m` = 1000 kg, `b` = 50 N s/m |
| Controller | PI, output limited to 0 to 4000 N |

## Requirements
The numbers are proposals for a learning model.

| ID | Requirement |
|---|---|
| CC-001 | For a step from rest to 10 m/s, rise time (10 % to 90 %) shall be under 5 s. |
| CC-002 | Speed shall overshoot the target by less than 10 %, for targets of 10 and 30 m/s. |
| CC-003 | Speed shall be within 2 % of the target at 30 s, for targets of 10 and 30 m/s. |
| CC-004 | The drive force shall stay within 0 to 4000 N. |

=== "Traditional"
    Choose the gains from the first-order plant, then simulate both targets.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Build `cruise_control.slx` in `agentic/` to meet CC-001 to CC-004. Explain the gains and show both step responses."
    2. **Check for common agent pitfalls:** tuning on the 10 m/s step only, so windup at 30 m/s goes unseen.

## Files: pick the Simulink or the MATLAB option
Run from the repository root. Use `agentic` in place of `traditional` for the agentic track. Copy each starter once: copying again replaces your file without asking.

**Simulink option** - draw the model. The starter has the ports and parameters only.

```matlab
copyfile('examples/02-adaptive-cruise-control/03-modelling/starter/cruise_control.slx', 'examples/02-adaptive-cruise-control/03-modelling/traditional/')
open_system('examples/02-adaptive-cruise-control/03-modelling/traditional/cruise_control.slx')
```

**Builder script option** - complete the `TODO` steps, then run it from your folder.

```matlab
copyfile('examples/02-adaptive-cruise-control/03-modelling/starter/build_cruise_control.m', 'examples/02-adaptive-cruise-control/03-modelling/traditional/')
edit examples/02-adaptive-cruise-control/03-modelling/traditional/build_cruise_control.m
```

**MATLAB-only simulation** (no Simulink):

```matlab
copyfile('examples/02-adaptive-cruise-control/03-modelling/starter/simulate_cruise.m', 'examples/02-adaptive-cruise-control/03-modelling/traditional/')
edit examples/02-adaptive-cruise-control/03-modelling/traditional/simulate_cruise.m
```

## Test your work
```matlab
setenv('MODEL_DIR', fullfile(pwd, 'examples', '02-adaptive-cruise-control', '03-modelling', 'traditional'))
runtests('tests/CruiseMilTest.m')      % Simulink model
runtests('tests/CruiseScriptTest.m')   % MATLAB-only simulation
setenv('MODEL_DIR', '')
```

- **Solution** (open after your own attempt): [`solution/`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/02-adaptive-cruise-control/03-modelling/solution)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Explain why the 30 m/s step needs anti-windup.
