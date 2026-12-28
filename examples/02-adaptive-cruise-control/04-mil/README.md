# MIL testing - 02 Adaptive Cruise Control

## Objective
Verify `acc_follow` against every requirement with scenario tests.

=== "Traditional"
    Write a `matlab.unittest.TestCase` with one scenario per requirement, then compare with `tests/AccScriptTest.m`.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Write failing scenario tests for each requirement first, then run them on my model. Report skipped tests."
    2. **Check for common agent pitfalls:** loosened tolerances, or scenarios that never reach the mode under test.

## Test your own work
On `main` these tests are skipped until you set `MODEL_DIR`. From the repository root (use `agentic` for that track):

Simulink model:

```matlab
if bdIsLoaded('acc_follow'), close_system('acc_follow'), end  % stops with an error if you have unsaved changes
setenv('MODEL_DIR', fullfile(pwd, 'examples', '02-adaptive-cruise-control', '03-modelling', 'traditional'))
runtests('tests/AccMilTest.m')
setenv('MODEL_DIR', '')
```

MATLAB-only simulation:

```matlab
if bdIsLoaded('acc_follow'), close_system('acc_follow'), end  % stops with an error if you have unsaved changes
setenv('MODEL_DIR', fullfile(pwd, 'examples', '02-adaptive-cruise-control', '03-modelling', 'traditional'))
runtests('tests/AccScriptTest.m')
setenv('MODEL_DIR', '')
```

## Solution
The same tests run against the answers on the [`solution` branch](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/02-adaptive-cruise-control/03-modelling/solution).

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm no tolerance was relaxed.

## Validation evidence
Passing `AccMilTest` and `AccScriptTest` output.

## Key learning
A test that never enters a mode says nothing about that mode.

## Resources
See [external sources](../../../common/resources/external-sources.md).
