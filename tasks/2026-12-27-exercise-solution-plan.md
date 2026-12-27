# Exercise and Solution Branches Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: superpowers:executing-plans or superpowers:subagent-driven-development. Steps use checkbox syntax.

**Goal:** `main` gives learners starter files; `solution` gives complete answers; the site built from `main` walks through both.

**Architecture:** One set of MIL tests on both branches, choosing the model folder at run time. Solutions live in `03-modelling/solution/` and are only ever committed to `solution` (the two builder scripts excepted, which are already in history).

**Tech Stack:** MATLAB/Simulink R2026b, `matlab.unittest`, GitHub Actions, MkDocs Material. No MATLAB locally: run tests in CI (`gh workflow run mil-tests.yml --ref <branch>`), and spend MATLAB Online hours only on the final learner walk-through.

**Spec:** `tasks/2026-12-27-exercise-solution-design.md`

## Global Constraints
- Scope: examples 00 and 01, phases 01-04.
- Model names `rc_plant`, `motor_speed`; first root Outport = measured signal; motor second Outport = `V_cmd`; workspace variables `V_in`, `omega_ref`; motor limit 12 V.
- Tests are MATLAB code only (no Simulink Test).
- Never hard-delete: move with `git mv`, or send to the Recycle Bin.
- PR per task into `main`; merging needs PSP's approval.

## Review Focus
- Untouched starter model checked by the learner: tests must fail with requirement messages, never pass.
- `MODEL_DIR` unset on `main`: MIL tests are skipped, not failed, and the build succeeds.
- Merging `main` into `solution` must not delete solution files.
- Starter and solution `.slx` share a name: tests must load the one in the chosen folder.
- Every solution link on the site resolves.

---

### Task 1: Tests choose the model folder
**Files:** Modify `tests/MotorControlMilTest.m`, `tests/RcCircuitMilTest.m`, `tests/LearnerModelTest.m`; move `examples/*/03-modelling/build_*.m` to `03-modelling/solution/`.

**Interfaces:** Produces the folder rule: `MODEL_DIR` if set; else `03-modelling/solution/` if it holds `build_<model>.m` (build into a temp folder); else `assumeFail("Not attempted: set MODEL_DIR to your model folder")`.

- [ ] Add failing test `LearnerModelTest/noModelAndNoSolutionIsSkipped`: with the solution folder hidden from the rule (env `MBD_NO_SOLUTION=1`, test use only), every MIL result has `Incomplete` true and `Failed` false. Run CI; expect FAIL.
- [ ] Move the builders, implement the rule, make `LearnerModelTest` negative controls skip when no solution builder exists.
- [ ] CI: all pass, none skipped. Also confirm in the log that a filtered test does not fail `buildtool test`; if it does, stop and report.
- [ ] Commit, PR, merge after approval.

### Task 2: `solution` branch
**Files (on `solution` only):** `03-modelling/solution/{rc_plant,motor_speed}.slx`; `01-requirements/{traditional,agentic}/requirements.md`; `02-architecture/{traditional,agentic}/architecture.md`; `.github/workflows/mil-tests.yml` (add `solution` to push branches).

**Interfaces:** Consumes Task 1's folder rule. Produces branch `solution` and file paths linked from the pages.

- [ ] Branch `solution` from `main`. Add failing test `SolutionTest/savedModelsPassRequirements`: each MIL suite passes with `MODEL_DIR` set to `solution/`. Expect FAIL (no `.slx`).
- [ ] Generate both `.slx` from the builders in a temporary CI step that uploads them as an artifact; commit the files; remove the step.
- [ ] Write the requirements and architecture documents from the phase 01 and 02 pages (same IDs, values and units).
- [ ] CI green on `solution`; commit and push.

### Task 3: Starters on `main`
**Files:** Create `03-modelling/starter/build_<model>.m`, `starter/<model>.slx`, `tests/StarterTest.m`, blank `requirements.md` and `architecture.md` in the four track folders per example; send `03-modelling/solution/` to the Recycle Bin.

**Interfaces:** Starter `.slx`: required root Outports and workspace variables, no dynamics. Starter script: same signature as the solution builder, with numbered `% TODO` steps, and it saves a model that loads.

- [ ] Add failing `StarterTest`: (a) each starter `.slx` loads with the required ports and variables; (b) each starter script runs and saves a model; (c) each MIL suite run on the starter folder has at least one failure.
- [ ] Generate the starter `.slx` by the same temporary CI step; write the scripts and templates.
- [ ] CI green: `StarterTest` passes, MIL suites skipped. Commit, PR, merge after approval.
- [ ] Merge `main` into `solution`, restoring the solution files before committing: `git merge --no-commit origin/main`, then `git checkout HEAD -- "examples/*/03-modelling/solution"`. Verify both `.slx` and builders exist and CI is green. Later merges then keep them.

### Task 4: Walkthrough pages
**Files:** `examples/0{0,1}-*/0{1,2,3,4}-*/README.md`, the two `reference-solution/README.md`, `docs/getting-started/first-steps-after-forking.md`, `README.md`, `agent.md` (branch rule), `CHANGELOG.md`, `plan.md`.

- [ ] Each phase page states: starter file, how to check your work, solution link (`.../tree/solution/...`), for both MATLAB and Simulink options in phase 03.
- [ ] Docs build passes; every solution link returns 200.
- [ ] In MATLAB Online: clone `main`, walk phase 03-04 for both examples from the starter; then clone `solution` and run `buildtool test`.
- [ ] Commit, PR, merge after approval; merge `main` into `solution`; check the live site.
