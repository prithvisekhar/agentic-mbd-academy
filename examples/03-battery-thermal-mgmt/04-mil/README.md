# MIL testing - 03 Battery Thermal Management

## Objective
Verify `btms_control` against every requirement with scenario tests.

=== "Traditional"
    Write a `matlab.unittest.TestCase` with one scenario per requirement, then compare with `tests/BtmsScriptTest.m`.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Write failing scenario tests for each requirement first, then run them on my model. Report skipped tests."
    2. **Check for common agent pitfalls:** loosened tolerances, or scenarios that never reach the mode under test.

## Test your own work
On `main` these tests are skipped until you set `MODEL_DIR`. From the repository root (use `agentic` for that track):

Simulink model:

```matlab
if bdIsLoaded('btms_control'), close_system('btms_control'), end  % stops with an error if you have unsaved changes
setenv('MODEL_DIR', fullfile(pwd, 'examples', '03-battery-thermal-mgmt', '03-modelling', 'traditional'))
runtests('tests/BtmsMilTest.m')
setenv('MODEL_DIR', '')
```

MATLAB-only simulation:

```matlab
if bdIsLoaded('btms_control'), close_system('btms_control'), end  % stops with an error if you have unsaved changes
setenv('MODEL_DIR', fullfile(pwd, 'examples', '03-battery-thermal-mgmt', '03-modelling', 'traditional'))
runtests('tests/BtmsScriptTest.m')
setenv('MODEL_DIR', '')
```

## Solution
The same tests run against the answers on the [`solution` branch](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/03-battery-thermal-mgmt/03-modelling/solution).

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm no tolerance was relaxed.

## Validation evidence
Passing `BtmsMilTest` and `BtmsScriptTest` output.

## Key learning
A test that never enters a mode says nothing about that mode.

## Resources
See [external sources](../../../common/resources/external-sources.md).
