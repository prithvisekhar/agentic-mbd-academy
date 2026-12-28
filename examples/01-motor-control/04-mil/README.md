# MIL testing - 01 Motor Control

## Objective
Verify `motor_speed` against `REQ-001` (settling time < 2.0 s), `REQ-002` (overshoot < 5%), `REQ-003` (steady-state error < 1%), `REQ-004` (zero-input), and `REQ-005` ($\lvert V_{\text{cmd}} \rvert \le 12$ V) using automated MIL tests (`buildtool test`).

=== "Traditional"
    1. Write a `matlab.unittest.TestCase` (or Simulink Test) suite checking settling time, overshoot, steady-state error, zero-input response, and the voltage limit.
    2. Run your tests and archive the results.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Write MIL tests for REQ-001 to REQ-005 on `motor_speed`. First run them with `Ki = 0` to confirm `testSteadyStateError` fails, then restore `Ki = 200` and rerun. Set `MODEL_DIR` to my model folder and report any skipped tests."
    2. **Check for common agent pitfalls:** agent testing only final value without checking overshoot/settling time, or relaxing tolerance instead of fixing controller gains.
    3. Compare with the repo's CI test in `tests/MotorControlMilTest.m`.

## Test your own model
On `main` the MIL tests are skipped until you point `MODEL_DIR` at your model, and a green badge says nothing about your work. To test yours:

1. Save it as `motor_speed.slx` in your `03-modelling/traditional/` or `03-modelling/agentic/` folder.
2. Make the motor speed its first root Outport and `V_cmd` its second, and define `omega_ref` in the model workspace.
3. Close the model, then run from the repository root (use `agentic` for that track):

```matlab
if bdIsLoaded('motor_speed'), close_system('motor_speed'), end  % stops with an error if you have unsaved changes
setenv('MODEL_DIR', fullfile(pwd, 'examples', '01-motor-control', '03-modelling', 'traditional'))
runtests('tests/MotorControlMilTest.m')
setenv('MODEL_DIR', '')
```

## Test your MATLAB-only simulation
From the repository root (use `agentic` for that track):

```matlab
setenv('MODEL_DIR', fullfile(pwd, 'examples', '01-motor-control', '03-modelling', 'traditional'))
runtests('tests/MotorControlScriptTest.m')
setenv('MODEL_DIR', '')
```

## Solution
The same tests run against the solution models on the [`solution` branch](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/01-motor-control/03-modelling/solution).

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm all 5 requirements are verified without relaxed tolerances.

## Validation evidence
Passing `MotorControlMilTest` output with `MODEL_DIR` set to your model folder.

## Key learning
Proving a test fails when integral action is disabled (`Ki = 0`) confirms the test actually guards `REQ-003`.

## Resources
See [external sources](../../../common/resources/external-sources.md).
