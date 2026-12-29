# Evidence pack - 01 Motor Control

## Objective
Collect dated evidence that each requirement was checked.

!!! warning "Scope"
    The report covers the MIL and MATLAB-only tests. Add SIL, static analysis and HIL results by hand.

=== "Traditional"
    1. Run the report below on your folder.
    2. Add your review gates, plots and the comparison log.

=== "Agentic (MCP)"
    1. Prompt your agent:
       > "Build the evidence pack from my folder. List every requirement with no evidence."
    2. **Check for common agent pitfalls:** reporting a skipped or missing test as passed.

## Create the report
Close `motor_speed` first, then from the repository root:

```matlab
addpath('examples/01-motor-control/09-evidence-pack')
make_evidence_pack('evidence.md', fullfile(pwd, 'examples', '01-motor-control', '03-modelling', 'traditional'))
```

Then use `common/templates/evidence-pack-template.md` for the rest.

## Human gate
Complete `review-gate.md` (copy from `common/templates/review-gate-template.md`). Read the report: every FAIL needs a fix or an explanation.

## Validation evidence
The generated report, review gates and comparison log.

## Key learning
Evidence that is not dated and repeatable is only a claim.

## Resources
See [external sources](../../../common/resources/external-sources.md).
