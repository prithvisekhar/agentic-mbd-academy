# MIL testing - Warm-up: RC Circuit

## Objective
Verify `rc_plant` against `REQ-001`, `REQ-002`, and `REQ-003` using automated Model-in-the-Loop (MIL) tests in MATLAB (`buildtool test`).

=== "Traditional"
    1. Write a `matlab.unittest.TestCase` (or Simulink Test) suite covering:
       - `testTimeConstant`: $V_c(\tau) \approx 5(1 - e^{-1}) \pm 0.1\,\text{V}$
       - `testSteadyState`: $V_c(5\tau) = V_{\text{in}} \pm 2\%$ (4.90 to 5.10 V)
       - `testZeroInput`: $V_c(t) = 0 \pm 10^{-3}\,\text{V}$ when $V_{\text{in}} = 0$
    2. Run your tests and save the report.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Write a MATLAB unit test for REQ-001 through REQ-003 that fails if the time constant is wrong by 10%. Set `MODEL_DIR` to my model folder, run `tests/RcCircuitMilTest.m` and report the results, including any skipped tests."
    2. **Check for common agent pitfalls:** agent loosening tolerances so a broken model passes, or testing only steady-state without checking $t = \tau$ (which misses a wrong `R*C` gain!).
    3. Compare with the repo's CI test in `tests/RcCircuitMilTest.m`.

## Test your own model
On `main` the MIL tests are skipped until you point `MODEL_DIR` at your model, and a green badge says nothing about your work. To test yours:

1. Save it as `rc_plant.slx` in your `03-modelling/traditional/` or `03-modelling/agentic/` folder.
2. Make the capacitor voltage its first root Outport, and define `V_in` in the model workspace.
3. Close the model, then run from the repository root (use `agentic` for that track):

```matlab
if bdIsLoaded('rc_plant'), close_system('rc_plant'), end  % stops with an error if you have unsaved changes
setenv('MODEL_DIR', fullfile(pwd, 'examples', '00-warmup-rc-circuit', '03-modelling', 'traditional'))
runtests('tests/RcCircuitMilTest.m')
setenv('MODEL_DIR', '')
```

## Test your MATLAB-only simulation
From the repository root (use `agentic` for that track):

```matlab
setenv('MODEL_DIR', fullfile(pwd, 'examples', '00-warmup-rc-circuit', '03-modelling', 'traditional'))
runtests('tests/RcCircuitScriptTest.m')
setenv('MODEL_DIR', '')
```

## Solution
The same tests run against the solution models on the [`solution` branch](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/00-warmup-rc-circuit/03-modelling/solution).

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm every requirement from Phase 01 has a passing, non-trivial test.

## Validation evidence
Passing `RcCircuitMilTest` output with `MODEL_DIR` set to your model folder.

## Key learning
Testing steady-state alone (`REQ-002`) cannot catch a wrong `R*C` value—you must test the dynamic time constant (`REQ-001`) as well.

## Resources
See [external sources](../../../common/resources/external-sources.md).
