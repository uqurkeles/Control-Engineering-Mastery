# Control Engineering Mastery

**Applied Control Engineering — MATLAB, Simulink, Simscape, Robotics & LTspice**

Five initial engineering labs joining classical control, state-space control, robotics, and analog electronics, with the broader interdisciplinary project library maintained separately in Engineering Mastery Hub. Software is learned **inside the projects**, not through separate Onramps.

## Central project library (CP01–CP34)

[**Engineering Mastery Hub — PROJECT_LIBRARY.md**](https://github.com/uqurkeles/Engineering-Mastery-Hub/blob/main/PROJECT_LIBRARY.md) is the canonical catalogue, containing all 34 applied projects and their detailed learning content, experiments, tools and outputs. The 29 future candidates include several engineering disciplines, not just control. IDs are stable, not a required execution order. Choose a project and approve its scope and appropriate working repository before creating its PLAN.md. The original 24-WP progression is tracked here separately.

## Initial roadmap (CP01–CP05)

| Project | Focus | Budget | Status |
|---|---|---:|---|
| [CP-01 DC Motor](CP-01_DC_Motor/PLAN.md) | Modeling, identification, classical and digital control | 3–4 h | Closed by learner (partial evidence) |
| [CP-02 Reaction Wheel](CP-02_Reaction_Wheel/PLAN.md) | Nonlinear dynamics, linearization, LQR, observer | 3–4 h | Numerical track closed (Multibody pending) |
| [CP-03 Robotic Arm](CP-03_Robotic_Arm/PLAN.md) | 2-DOF kinematics, Multibody, tracking, motor sizing | 3–4 h | Reading-only (not tracked) |
| [CP-04 Op-Amp](CP-04_OpAmp_Stability/PLAN.md) | Analog loop gain, capacitive loading, compensation | 1–2 h | Study closed; WP04 PM PASS, LOAD OS FAIL |
| [CP-05 LDO](CP-05_LDO_Stability/PLAN.md) | Small-signal stability, ESR/Cout, load transient | 2–3 h | Study closed (educational model; partial verification) |

**12–17 hours of active work**, excluding installation and debugging (allow an extra 3–6 h).

## Start or resume

1. Read [STATE.md](STATE.md) to identify the **single active work package**. If no project is active, consult [PROJECT_LIBRARY.md](https://github.com/uqurkeles/Engineering-Mastery-Hub/blob/main/PROJECT_LIBRARY.md) and let the learner select a candidate.
2. Read [MASTER_PLAN.md](MASTER_PLAN.md) and the project's `PLAN.md` for the agreed scope, experiments and PASS criteria.
3. Perform **one work package at a time**; no unapproved scope expansion.
4. After **every task/lesson/work package**, update [STATE.md](STATE.md) and append to [SESSION_LOG.md](SESSION_LOG.md). Do not mark a simulation PASS without verified results.

**Next:** separate 125 W Buck Converter project, when ready. CP03 remains reading-only.

[CP04 study report (Quarto + Typst)](CP-04_OpAmp_Stability/Documentation/Study_Report.qmd) · [CP05 study report (Quarto + Typst)](CP-05_LDO_Stability/Documentation/Study_Report.qmd).

## Repository conventions

- `PLAN.md` in each CP folder is the contract (scope, inputs, outputs, experiments and definition of done).
- Working files (`.m`, `.slx`, `.asc`) are added as they are created; simulation results are not fabricated.
- `RESULTS.md` is added only when meaningful verified data exists.
- Resources: Nise (classical controls); Franklin, Åström–Murray, Ellis, and System Dynamics as needed.
- Existing 125 W Buck Converter is a **separate project**, not duplicated here.

## Workflow policy

Physical system → equations and assumptions → software model → control/analysis → experiments → measured metrics → checkpoint. Further details: [WORKFLOW.md](WORKFLOW.md).
