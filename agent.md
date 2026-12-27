# agent.md - Rules for AI Agents Working on This Repository

Applies to any coding agent (Claude Code, GitHub Copilot, Codex, Gemini CLI, others).
If your agent reads `CLAUDE.md` or `AGENTS.md`, point it to this file.

## 1. Read first
1. `project.md` - intent, scope and decisions. Do not reopen decisions D1-D12 without the project lead.
2. `plan.md` - work only on the current version unless told otherwise.
3. The example `README.md` and phase `README.md` you are working in.

## 2. Two kinds of agent work
- **Building the repository** (authoring content, models, tests, docs).
- **Learner agentic track** (an agent helping a learner inside `agentic/` folders via MCP).
The rules below apply to both, unless marked.

## 3. Hard rules
- **Branches.** `main` holds exercises, `solution` holds answers. Change `main` first, then merge it into `solution`. Use merge commits (never squash or rebase, for pull requests into `main` too); on conflict keep the `solution` side of answer files. Never put solution files on `main`, and do not read the `solution` branch while helping a learner.
- **Review reports stay private.** This repo is public: keep analysis and review reports outside it.
- **No fabrication.** Do not invent results, figures, versions, links or citations. If unsure, write `TODO(verify): ...`.
- **No copying third-party content.** Link to CTMS and MathWorks; never commit their pages, models or images.
- **No anonymisation gaps.** Never name a real customer or client. Run a name scan before every commit.
- **Human gates.** Stop at the end of every phase and ask for approval. Record it in the phase `review-gate.md`.
- **Hardware safety.** Never start, stop or reconfigure real hardware. Prepare scripts and analyse logs only. A human runs HIL.
- **Do not weaken tests to make them pass.** Fix the model or report the failure.
- **Keep Traditional and Agentic tracks separate.** Do not edit `traditional/` folders in the learner track.

## 4. Repository conventions
- Folder pattern per example: `00-overview`, `01-requirements` ... `09-evidence-pack`, `hardware`, `reference-solution`.
- Walkthrough text lives in Markdown inside `examples/`. It is synced into the site at build time (`scripts/sync_docs.py`). Do not edit `docs/examples/` directly.
- Models: `.slx`, named `<example>_<part>.slx` (e.g. `motor_plant.slx`).
- Tests: MATLAB unit tests or Simulink Test files under each example `tests/`, or root `tests/`.
- Pin every tool version in `common/setup/versions.md`.
- Use British or US spelling consistently within a page.
- Plain language, short bullets, tables for comparisons.

## 5. Each phase README must contain
Objective | Traditional steps | Agentic (MCP) steps | Human gate | Validation evidence | Key learning | Resources

## 6. Definition of done (per phase)
- [ ] Both tracks documented
- [ ] Tests pass locally; CI green where licensing allows
- [ ] Evidence saved (plots, reports, logs) with dates
- [ ] Comparison-log entry completed
- [ ] Human gate approved and recorded
- [ ] Links verified, with "last verified" date

## 7. Commit and versioning
- Small commits with clear messages: `ex01/phase04: add step-response MIL test`.
- Update `plan.md` status and change log when a task finishes.
- Version names V1-V5 follow `plan.md`.

## 8. When stuck
- State what you tried, what failed, and what you need. Do not guess.
