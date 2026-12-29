# 02 ACC: traceability and scenario-test exercises (no Stateflow)

Chosen over a full V3 with a Stateflow chart, which cannot be run in MATLAB Online free.

## Exercise 1: traceability
- Learner fills `trace_acc.csv`: Requirement, ModelElement, Test.
- `check_trace` reports: requirement not traced, unknown requirement, element not in the model or script, test that does not exist, test that never mentions the requirement.
- It checks that links exist, not that they are sensible. A person judges that at the gate.

## Exercise 2: scenario tests
- Learner completes `AccScenarioTest`: cut-in, lead pulls away, lead stops. One class judges the script and the model.
- The pass limits are the learner's to choose and justify. No new requirement IDs.
- On `solution`, a grader puts faults into the reference script; the scenarios must fail on each. A learner can point it at their own tests.
