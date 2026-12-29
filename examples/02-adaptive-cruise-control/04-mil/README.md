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

## Exercise: scenario tests
The requirement tests use one situation each. Now write tests for three others: a cut-in, a lead that pulls away and a lead that stops.

```matlab
copyfile('examples/02-adaptive-cruise-control/04-mil/starter/AccScenarioTest.m', 'examples/02-adaptive-cruise-control/04-mil/traditional/')
edit examples/02-adaptive-cruise-control/04-mil/traditional/AccScenarioTest.m
```

```matlab
setenv('MODEL_DIR', fullfile(pwd, 'examples', '02-adaptive-cruise-control', '03-modelling', 'traditional'))
runtests('examples/02-adaptive-cruise-control/04-mil/traditional/AccScenarioTest.m')
setenv('MODEL_DIR', '')
```

- The one class judges your script and your model; an option you did not build is skipped.
- Choose the pass limits yourself and write down why.
- A test that passes proves little until you have seen it fail. Break your controller on purpose (for example, change the 1.5 s headway) and check that a test catches it. Then undo the change.
- **Solution and grader** (open after your own attempt): [`04-mil/solution`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/02-adaptive-cruise-control/04-mil/solution)

To grade your scenarios against faulty controllers, on the `solution` branch:

```matlab
setenv('SCENARIO_DIR', fullfile(pwd, 'examples', '02-adaptive-cruise-control', '04-mil', 'traditional'))
runtests('tests/AccExerciseSolutionTest.m', 'ProcedureName', 'scenarios*')
setenv('SCENARIO_DIR', '')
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
