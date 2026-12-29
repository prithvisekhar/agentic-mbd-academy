# Changelog
## Unreleased
- 02: cruise control rebuild exercise. 02 and 03: Stateflow chart exercises.
- 02 ACC: traceability exercise (`check_trace`) and scenario-test exercise, with starters. No Stateflow needed.

## V1 - 2026-11-30
- Initial repository skeleton, docs site, CI workflows, templates and project files.
## V1 - 2026-12-27
- Removed the mains lightbulb option; marked unbuilt rigs "do not build".
- Corrected the motor sign-error pitfall; stated what is available today.
- Pinned the MIL runner to ubuntu-24.04.
- MIL tests can check a learner model through `MODEL_DIR`.
- Motor controller limited to 12 V with anti-windup (REQ-005).
- Exercise (`main`) and solution branches, with starter files for examples 00 and 01.
- MATLAB-only simulations for examples 00 and 01 with their own requirement tests; one recorded agent attempt (without MCP) on `solution`.
- Examples 02 and 03, phases 01-04, with mode logic in a MATLAB Function block.
- Example 01 phases 05-09: pages, run comparison, code checks, HIL log analysis and evidence report. Code generation, SIL and HIL are untested.
