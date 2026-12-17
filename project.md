# project.md - Agentic MBD Academy: Project Definition

Version: V1 (skeleton) | Status: Approved direction, build in progress | Owner: Project Lead (Global AI First Academy)

## 1. Intent (the why)
- Help engineers move from **learning MBD** to **demonstrable, deployable capability** in agentic MBD.
- Teach how to **direct, supervise and verify** an AI agent working on Simulink models through MCP.
- Show, with evidence, where agents add value and where human judgement stays essential.
- Capability journey: LEARN -> PRACTICE -> PROVE -> APPLY -> DEPLOY -> IMPACT -> SHARE -> SCALE.

## 2. Target learners (paths)
| Learner | Path |
|---|---|
| Fresher or new to MBD | Warm-up -> 01 (both tracks) -> 02 |
| Controls engineer cross-skilling to agentic | 01 (agentic track) -> 03 |
| Test or V&V engineer | 02 (phases 01, 04, 06) -> 03 (04, 08) |
| Embedded or HIL engineer | 00 -> 03 (phases 05-08) |
| Consultant or architect | Overview pages, 02 evidence pack, comparison logs |

## 3. Goals
- One common folder structure, three guided walkthroughs plus one warm-up.
- Every phase shows Traditional vs Agentic (MCP) side by side.
- Every phase ends with a human approval gate and validation evidence.
- Site published to GitHub Pages on every push to `main`.
- MIL tests run in CI where licensing allows.
- Learners fork, walk through by need, and keep evidence in `learner/`.

## 4. Non-goals
- Not a replacement for MathWorks training or CTMS theory.
- Not a certified functional-safety process (ISO 26262 awareness only).
- Not a hardware product. HIL rigs are low-cost learning rigs.

## 5. Anti-goals (failure even if it "works")
- Learners accept agent output without understanding the model.
- Completion is counted instead of demonstrated capability.
- Agents drive real hardware without a human present.
- Third-party content is copied into the repository.

## 6. Phases (same in every example)
01 Requirements | 02 Architecture | 03 Modelling | 04 MIL | 05 Code generation | 06 SIL |
07 Static analysis | 08 HIL | 09 Evidence pack

Phases 01-04 contain `traditional/` and `agentic/` sub-folders.

## 7. Examples and focus
| Example | Focus | Distinct learning | Tier 1 | Tier 2 |
|---|---|---|---|---|
| 00 RC warm-up | First hardware run | First-order system, digital output | CTMS RC Circuit activity | Arduino "Get Started" example |
| 01 Motor | Plant + controller | PID tuning, MIL vs SIL equivalence | CTMS DC Motor Speed/Position + DC Motor activity | Arduino PID example |
| 02 ACC | System-level control | Mode logic (speed vs spacing), scenario tests, traceability | CTMS Cruise Control (model only) | MPC ACC example; ACC with Sensor Fusion |
| 03 BTMS | Hybrid Simulink + Stateflow | Modes Off/Cooling/Heating/Fault, digital I/O, hysteresis | CTMS Lightbulb (optional, supervised) + TCLab (default) | Coolant Control example; EV BTMS example |

## 8. Decisions made
| # | Decision | Reason |
|---|---|---|
| D1 | Common phase structure for all examples | Learn the pattern once, reuse it |
| D2 | Four-tier resource ladder | Moves from free basics to industrial examples |
| D3 | Link, do not copy, external content | Copyright and licence respect |
| D4 | MkDocs Material for the site | Content tabs show Traditional vs Agentic side by side |
| D5 | Single source: walkthrough Markdown lives in `examples/`, synced into the site at build | No duplication |
| D6 | Arduino-class hardware; TCLab default for BTMS | Low cost, inclusive, DC (safe) |
| D7 | Lightbulb (AC) only as supervised option | Mains safety |
| D8 | Use current Simulink Support Package for Arduino, not legacy ArduinoIO | CTMS hardware notes date from around 2017 |
| D9 | Core toolboxes required; Tier 2 toolboxes optional | Keeps "anyone" realistic |
| D10 | Pin tool versions and record "last verified release" | Agentic toolkits update frequently |
| D11 | Humans run HIL; agents prepare and analyse only | Safety |
| D12 | "Legacy model modernisation" as an agentic task | Mirrors real migration work, uses 2017-era sources well |

## 9. Constraints
- **Licensing:** GitHub-hosted MATLAB CI auto-licenses products only for public repositories, and excludes transformation products (e.g. MATLAB Coder, Embedded Coder). SIL code generation runs locally or with a batch licensing token.
- **Toolboxes:** core = MATLAB, Simulink, Stateflow, Control System Toolbox, Simulink Test. Optional = Model Predictive Control Toolbox, Automated Driving Toolbox, Simscape, Simscape Battery, Embedded Coder, Polyspace.
- **Agentic tooling:** MATLAB MCP Server, MATLAB Agentic Toolkit, Simulink Agentic Toolkit (MathWorks, GitHub). Versions pinned in `common/setup/versions.md`.
- **Forks:** Actions and Pages are disabled by default in forks; learners must enable them.

## 10. Measurement
- Capability funnel: AWARE -> EDUCATED -> VALIDATED -> EXPERIENCED -> DEPLOYABLE -> DEPLOYED -> IMPACTING -> MULTIPLIER.
- Per phase (both tracks): time, iterations, human corrections, agent-introduced errors and how caught, coverage, equivalence (MIL vs SIL vs HIL).
- Proficiency proof: learner finds and explains at least one agent error per phase (Bloom: Evaluate).
- Kirkpatrick focus: L3 (applied on real work) and L4 (business results) for programme reporting.

## 11. Open items (to confirm)
- Licence for this repository's own content (e.g. MIT for code, CC BY 4.0 for docs) - owner decision.
- Public vs private repository (affects free CI licensing and content sensitivity).
- Exact pinned MATLAB release and toolkit versions.
- Verify each CTMS page against the pinned MATLAB release.

## 12. Left to the builder
- Model internals, test case details, diagrams and page wording, within the rules in `agent.md`.
