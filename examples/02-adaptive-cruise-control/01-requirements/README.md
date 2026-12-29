# Requirements - 02 Adaptive Cruise Control

## Objective
Testable requirements for set speed, safe gap and acceleration limits. The numbers are proposals for a learning model.

| ID | Requirement |
|---|---|
| REQ-001 | With no close lead, speed shall reach the set speed of 30 m/s from 20 m/s within 0.5 m/s by 30 s. |
| REQ-002 | Speed shall never exceed the set speed by more than 0.5 m/s. |
| REQ-003 | Behind a lead at 22 m/s, the gap shall be within 2 m of the desired gap (5 + 1.5 v) at 60 s. |
| REQ-004 | When the lead brakes from 25 to 15 m/s at 2 m/s^2, the gap shall stay above 10 m. |
| REQ-005 | The acceleration command shall stay within -3 to 2 m/s^2. |


=== "Traditional"
    Write the shall-statements into `traditional/requirements.md`, with units and a verification method.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Draft testable requirements for set speed, safe gap and acceleration limits. Include tolerances and verification methods. Wait for my approval."
    2. **Check:** vague tolerances, missing initial conditions, missing units.

## Files
- **Starter:** [`traditional/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/02-adaptive-cruise-control/01-requirements/traditional/requirements.md) or [`agentic/requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/main/examples/02-adaptive-cruise-control/01-requirements/agentic/requirements.md)
- **Solution** (open after your own attempt): [`requirements.md`](https://github.com/prithvisekhar/agentic-mbd-academy/blob/solution/examples/02-adaptive-cruise-control/01-requirements/traditional/requirements.md)

## Exercise: traceability
Do this after modelling and MIL testing. Link each requirement to the part of your model that meets it and to the test that proves it.

```matlab
copyfile('examples/02-adaptive-cruise-control/01-requirements/starter/trace_acc.csv', 'examples/02-adaptive-cruise-control/01-requirements/traditional/')
edit examples/02-adaptive-cruise-control/01-requirements/traditional/trace_acc.csv
addpath('examples/02-adaptive-cruise-control/01-requirements')
findings = check_trace('examples/02-adaptive-cruise-control/01-requirements/traditional/trace_acc.csv', ...
    'examples/02-adaptive-cruise-control/03-modelling/traditional')
```

| Column | Simulink option | MATLAB option |
|---|---|---|
| ModelElement | A block name, such as `Mode logic` | Text copied from `simulate_acc.m` |
| Test | `ClassName/methodName`, such as `AccScriptTest/testBrakingLead` | The same |

- Put quotes round a value that contains a comma.
- The test must mention the requirement ID, for example in its failure message.
- An empty table means every link exists. It does not mean the links make sense: check that at the human gate.
- **Solution** (open after your own attempt): [`01-requirements/solution`](https://github.com/prithvisekhar/agentic-mbd-academy/tree/solution/examples/02-adaptive-cruise-control/01-requirements/solution)

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Confirm every requirement has a number and a unit.

## Validation evidence
Requirements table with trace links.

## Key learning
A requirement without a number and a starting condition cannot become a pass/fail test.

## Resources
See [external sources](../../../common/resources/external-sources.md).
