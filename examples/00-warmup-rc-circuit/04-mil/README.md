# MIL testing - Warm-up: RC Circuit

## Objective
Verify `rc_plant` against `REQ-001`, `REQ-002`, and `REQ-003` using automated Model-in-the-Loop (MIL) tests in MATLAB (`buildtool test`).

=== "Traditional"
    1. Write a `matlab.unittest.TestCase` (or Simulink Test) suite covering:
       - `testTimeConstant`: $V_c(\tau) \approx 5(1 - e^{-1}) \pm 0.1\,\text{V}$
       - `testSteadyState`: $V_c(5\tau) = V_{\text{in}} \pm 2\%$ (4.90 to 5.10 V)
       - `testZeroInput`: $V_c(t) = 0 \pm 10^{-3}\,\text{V}$ when $V_{\text{in}} = 0$
    2. Run `buildtool test` in MATLAB and save the test report.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Write a MATLAB unit test for REQ-001 through REQ-003 that fails if the time constant is wrong by 10%. Run `buildtool test` and report the results."
    2. **Check for common agent pitfalls:** agent loosening tolerances so a broken model passes, or testing only steady-state without checking $t = \tau$ (which misses a wrong `R*C` gain!).
    3. Compare with the repo's CI test in `tests/RcCircuitMilTest.m`.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm every requirement from Phase 01 has a passing, non-trivial test.

## Validation evidence
Passing `buildtool test` output / CI green badge for `RcCircuitMilTest`.

## Key learning
Testing steady-state alone (`REQ-002`) cannot catch a wrong `R*C` value—you must test the dynamic time constant (`REQ-001`) as well.

## Resources
See [external sources](../../../common/resources/external-sources.md).
