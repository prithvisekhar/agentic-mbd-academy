# MIL testing - 01 Motor Control

## Objective
Verify `motor_speed` against `REQ-001` (settling time < 2.0 s), `REQ-002` (overshoot < 5%), `REQ-003` (steady-state error < 1%), and `REQ-004` (zero-input) using automated MIL tests (`buildtool test`).

=== "Traditional"
    1. Write a `matlab.unittest.TestCase` (or Simulink Test) suite checking settling time, overshoot, steady-state error, and zero-input response.
    2. Run `buildtool test` in MATLAB and archive the test results.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Write MIL tests for REQ-001 to REQ-004 on `motor_speed`. First run them with `Ki = 0` to confirm `testSteadyStateError` fails, then restore `Ki = 200` and rerun `buildtool test`."
    2. **Check for common agent pitfalls:** agent testing only final value without checking overshoot/settling time, or relaxing tolerance instead of fixing controller gains.
    3. Compare with the repo's CI test in `tests/MotorControlMilTest.m`.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm all 4 requirements are verified without relaxed tolerances.

## Validation evidence
Passing `buildtool test` output / CI green badge for `MotorControlMilTest`.

## Key learning
Proving a test fails when integral action is disabled (`Ki = 0`) confirms the test actually guards `REQ-003`.

## Resources
See [external sources](../../../common/resources/external-sources.md).
