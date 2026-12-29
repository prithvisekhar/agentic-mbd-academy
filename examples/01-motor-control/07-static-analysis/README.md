# Static analysis - 01 Motor Control

## Objective
Find code problems without running the code.

!!! warning "Scope"
    The script below checks MATLAB `.m` files. Checking generated C code needs a tool such as Polyspace and is not covered.

=== "Traditional"
    1. Run the check below on your folder.
    2. Fix each finding, or write down why it stays.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Run the code checks on my folder. For each finding propose a fix or a justification, and wait for my approval."
    2. **Check for common agent pitfalls:** suppressing a finding with a comment instead of fixing it.

## Run the code checks
```matlab
addpath('examples/01-motor-control/07-static-analysis')
findings = run_code_checks('examples/01-motor-control/03-modelling/traditional')
```

An empty table means no findings. It does not mean the code is correct. A folder with no `.m` files is an error: a Simulink-only folder has nothing for this check.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Approve every justification.

## Validation evidence
Findings table and justification notes.

## Key learning
Static analysis finds code smells, not wrong requirements.

## Resources
See [external sources](../../../common/resources/external-sources.md).
