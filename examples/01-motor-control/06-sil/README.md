# SIL testing - 01 Motor Control

## Objective
Show that the generated code behaves like the model (back-to-back testing).

!!! warning "Partly untested"
    The comparison function is tested. The SIL simulation itself needs Embedded Coder and has not been run here.

=== "Traditional"
    1. Simulate in Normal (MIL) mode and keep `t` and `omega`.
    2. Simulate the controller in SIL mode and keep `t` and `omega`.
    3. Compare the two runs with `compare_runs` (below).

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Run MIL and SIL with the same input, compare them, and explain any difference. Do not widen the tolerance."

## Compare two runs
From the repository root:

```matlab
addpath('examples/01-motor-control/06-sil')
result = compare_runs(tMil, omegaMil, tSil, omegaSil, 1e-6)
```

`result.pass` is true only when the second run covers the whole first run and stays within the tolerance. Choose and record the tolerance before you look at the result.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Approve the tolerance and why it is that size.

## Validation evidence
Both runs, the tolerance, and `result.maxError`.

## Key learning
Fix the tolerance before comparing, or it will grow to fit the error.

## Resources
See [external sources](../../../common/resources/external-sources.md).
