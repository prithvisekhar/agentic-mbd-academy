# Design: exercise branch and solution branch (approved 2026-12-27)

## Intent
Learners start from starter files, check their own work, and can look up a solution without tripping over it.

## Scope
Examples 00 and 01, phases 01-04. Other examples and phases stay marked as planned.

## Approaches considered
1. `main` = exercise, `solution` = solutions (chosen).
2. Solutions in a folder on `main`: simpler upkeep, but not what was asked and easy to see by accident.

## Design
| Item | `main` | `solution` |
|---|---|---|
| Requirements, architecture | Blank templates in `traditional/` and `agentic/` | Filled in |
| MATLAB option | Builder script skeleton with steps left to do | Complete script |
| Simulink option | `.slx` with ports and parameters only | Complete `.slx` |
| Tests | Judge the learner's model; "not attempted" (skipped) until there is one | Same tests against the solutions |

- MIL tests stay as MATLAB code (Simulink Test is not on the free tier).
- Pages build from `main`: each phase names the starter file, how to check it, and links the solution.
- Changes land on `main`, then are merged into `solution`.
- The complete builder scripts move off `main`. Not hidden: public repo and history still hold them.
