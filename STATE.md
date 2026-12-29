# STATE — Applied Control Engineering

**Updated:** 2026-12-29 (Europe/Istanbul)  
**Program version:** 1.0  
**Study progression:** 7 / 24 WPs completed or administratively closed (29.2%); 1 / 5 projects closed for progression.  
**Formal verification:** 1 / 24 WPs fully verified; 0 / 5 projects formally passed. CP-01 closed at learner's explicit direction, with only partial evidence submitted.  
**Current work:** **CP02-WP02 — Linearization, Controllability & Observability**.

| Project | Study status | Closed WPs | Next |
|---|---|---:|---|
| CP-01 DC Motor | CLOSED BY LEARNER (not fully verified) | 6/6 | None |
| CP-02 Reaction Wheel | IN PROGRESS | 1/5 | CP02-WP02 |
| CP-03 Robotic Arm | NOT STARTED | 0/5 | CP03-WP01 |
| CP-04 Op-Amp | NOT STARTED | 0/4 | CP04-WP01 |
| CP-05 LDO | NOT STARTED | 0/4 | CP05-WP01 |

## CP-01 closeout
- Learner explicitly requested to count WP01–WP06 as completed for progression and move on. Do not reinterpret this as proof of execution or a technical PASS.
- WP02.01 and WP02.02 actual MATLAB output verified; WP02.03 analytical check and user code recorded. WP01 formal state-space/inertia verification and WP02.04–06/WP03–06 experiment outputs not supplied.
- Existing evidence and user script retained in [CP-01 results](CP-01_DC_Motor/RESULTS.md). No fabricated results or additional MATLAB/Simulink artifacts.
- Do not reassign CP-01 unless learner requests it; missing evidence remains available for optional later verification.

## CP-02 checkpoint
- WP01 PASS (assistant-completed on learner request): derived nonlinear model, equilibria and reaction torque signs. Jp=0.009 kg*m^2, Jw=0.000125 kg*m^2, K=0.4905 N*m.
- Actual independent RK4 experiments (not MATLAB execution): initial angles 0/2/5 deg at u=0 reach 0/39.705749/94.404539 deg at 0.5 s. Max energy drift <1.1e-12 J; step-halving error <6e-9 deg.
- Artifacts: [RESULTS.md](CP-02_Reaction_Wheel/RESULTS.md), wp01_nonlinear.m (MATLAB ode45 counterpart, unrun in MATLAB), wp01_rk4.js, wp01_rk4.csv.
- **Next: WP02** linearize at upright; derive A,B,C,D, eigenvalues, controllability/observability using declared sensors, compare linear vs nonlinear with small/large initial angles. Use WP01 model; no repetition.
- No swing-up; local upright stabilization only.

## Workflow
- Read this state, MASTER_PLAN.md and active PLAN.md before starting.
- Give tasks, physical context, parameters and acceptance criteria; learner writes code/derives results. Hints before complete solutions unless explicitly requested.
- Update STATE.md and append SESSION_LOG.md after every task/lesson; save actual artifacts/results. Distinguish study closure from verified technical PASS.

**Elapsed active time:** not measured.
