# plan.md - Versioned Build Plan

Rule: each version ends with a review by the project lead before the next starts.
Status keys: [ ] to do, [~] in progress, [x] done.

## V1 - Skeleton, site and Motor MIL
- [x] Common folder structure, phase templates, learner folder
- [x] MkDocs Material config and GitHub Pages workflow
- [x] MIL test workflow (MATLAB build tool) with structure sanity test
- [x] Resource ladder pages and `resources.yml` per example
- [x] project.md, plan.md, agent.md
- [x] Choose repository content licence (CC BY 4.0)
- [ ] Pin MATLAB release and agentic toolkit versions in `common/setup/versions.md`
- [ ] Verify CTMS and MathWorks links; add "last verified" dates
- [~] 00 Warm-up: RC circuit model, MIL test, Arduino wiring guide
- [~] 01 Motor: requirements (both tracks), plant model, PID, MIL tests
- [ ] First enable-in-fork test with a pilot learner

**Exit criteria:** site live; CI green; one learner completes 00 and 01 phases 01-04.

## V2 - Motor control complete
- [~] 01 phases 05-09 (pages and tools written; code generation, SIL, HIL untested): code generation, SIL back-to-back, static analysis, Arduino HIL, evidence pack
- [ ] Agentic legacy modernisation task (CTMS DC Motor model -> current release)
- [ ] Comparison-log analysis for 01 (Traditional vs Agentic)

**Exit criteria:** MIL vs SIL equivalence shown; HIL logs committed; comparison log complete.

## V3 - Adaptive Cruise Control
- [~] Tier 1 CTMS Cruise Control rebuild (exercise written; agentic run not recorded)
- [~] Own Stateflow mode logic: speed vs spacing control (exercise written; agentic run not recorded)
- [~] Requirements traceability (checker and exercise written; agentic run not recorded)
- [~] Scenario-based tests (exercise written); optional MPC variant (Tier 2) not started
- [ ] PIL / two-board or CAN HIL guide

## V4 - Battery Thermal Management
- [~] Own Stateflow chart: Off / Cooling / Heating / Fault with hysteresis (exercise written; agentic run not recorded)
- [ ] Digital I/O mapping: heater, fan or pump outputs; fault input
- [ ] TCLab HIL guide
- [ ] Optional Tier 2: Simscape Battery coolant control comparison

## V5 - Paths, capstone and dashboard
- [ ] Learner path pages finalised with entry skills and time estimates
- [ ] Capstone brief and rubric
- [ ] Comparison dashboard (aggregate learner comparison logs)
- [ ] Contribution guide: learner -> contributor -> mentor

## Backlog / ideas
- Polyspace agentic track (optional toolkit)
- Requirements Toolbox traceability variant
- System Composer architecture variant

## Change log
- V1 (2026-11-30): skeleton created.
- V1 (2026-12-18): GitHub Pages live, CC BY 4.0 licence added, Example 00 & Example 01 (Phases 01-04 + Simulink MIL tests) passing on MATLAB R2026b CI.
- V1 (2026-12-27): 00 and 01 set back to in progress (review gates and evidence not recorded); mains option removed; CI runner pinned.
- V1 (2026-12-27): exercise and solution branches; starters for 00 and 01 phases 01-04.
- V1 (2026-12-28): examples 02 and 03 phases 01-04 brought forward; Stateflow chart still to do.
