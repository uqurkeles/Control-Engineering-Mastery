# Applied Control Engineering — Master Plan v1.0

**Approved:** 29 December 2026 | **Current state:** see [STATE.md](STATE.md). This is the original five-project, 24-WP contract; future project ideas are in [Engineering Mastery Hub project library](https://github.com/uqurkeles/Engineering-Mastery-Hub/blob/main/PROJECT_LIBRARY.md) and are selected independently.

## Mission

Practice classical and modern control using actual physical/electronic models, with MATLAB/Simulink/Simscape/LTspice skills refreshed **while building**. No separate MATLAB course or Onramp. Prefer compact, high-learning-value experiments to repetitive portfolio paperwork.

| ID | Project | Core learning | Tools | Active budget |
|---|---|---|---|---:|
| CP-01 | DC Motor Modeling, Identification & Control | Dynamics, tf/ss, transient/frequency analysis, parameter estimation, PID and digital loop | MATLAB, Simulink, Simscape Electrical | 3–4 h |
| CP-02 | Reaction Wheel Inverted Pendulum | Nonlinear system, unstable equilibrium, linearization, LQR and observer | MATLAB, Simulink, Simscape Multibody | 3–4 h |
| CP-03 | 2-DOF Robotic Arm | Kinematics, dynamics, coupling, trajectories and load/power | Multibody, Robotics System Toolbox | 3–4 h |
| CP-04 | Op-Amp Stability & Compensation | Loop gain, capacitive loading, margin and compensation | MATLAB, LTspice | 1–2 h |
| CP-05 | LDO Modeling & Stability | DC regulation, dropout, loop poles/zeros, ESR/Cout and load transients | MATLAB, LTspice | 2–3 h |

**WP index — 24 packages**:

- CP-01 (6): WP01 motor equations/tf/ss → WP02 step, roots, Bode/Nyquist → WP03 Simscape validation → WP04 identification → WP05 P/PI/PID, load and anti-windup → WP06 discrete controller.
- CP-02 (5): WP01 nonlinear dynamics/equilibrium → WP02 linearization/controllability/observability → WP03 pole placement/LQR → WP04 observer → WP05 Multibody, disturbance and actuator limits.
- CP-03 (5): WP01 2R physical model → WP02 FK/IK/workspace → WP03 coupled dynamics → WP04 tracking and gravity compensation → WP05 payload/torque/speed/power.
- CP-04 (4): WP01 amplifier feedback model → WP02 loop gain and CL sweep → WP03 compensation → WP04 validation.
- CP-05 (4): WP01 DC regulation/dropout → WP02 small-signal model → WP03 Cout/ESR/load sweeps → WP04 justified component selection.

## Prerequisites and transfer

| Skill learned/used first | Reused later |
|---|---|
| CP-01: mathematical model, tf/ss, step, root locus, Bode/Nyquist, PM, PI/PID, actuator limits | CP-02/03 and CP-04/05 |
| CP-01: identification and separate validation dataset | Future real motor testing |
| CP-02: nonlinear equations, equilibrium, linearization, state-feedback/LQR/observer | CP-03, later drone |
| CP-02: Multibody joint actuation/sensing | CP-03 |
| CP-03: 2R FK/IK, coupling, tracking, torque-speed-power | Motor/robot/drone programs |
| CP-04: analog feedback injection, phase margin, compensation | CP-05 and existing buck |
| CP-05: Cout/ESR, load transient, regulation and uncertainty | Existing 125 W buck, PCB supply rails |

## Rules / boundaries

1. **No stand-alone software lessons.** New APIs or Simulink blocks are introduced when required by a specific WP.
2. Every WP: physical question → assumptions and governing math → modeling → controlled comparison → explanation → PASS/PARTIAL/BLOCKED checkpoint.
3. Record parameters and units. Choose measurable controller targets **before** tuning. Compare identical assumptions and scenarios.
4. Existing example/CAD/URDF is allowed with attribution; understand the system rather than merely run a demo.
5. An unrun model is not PASS. An idealized model is not a physical measurement.
6. Limit each project to its planned scope. If a problem exceeds 20–30 minutes of troubleshooting, record the cause and simplify/park without faking results.
7. Work-package time budgets are targets; allow 3–6 hours overall extra for licenses, model issues and tool setup.
8. End **every lesson** by updating `STATE.md` and appending `SESSION_LOG.md`. Include results, artifacts, new APIs, blockers, remaining work and next WP.
9. At the end of each project: working model; relevant figures and one results comparison; 3–5 competency questions; final checkpoint.

## Detailed project contracts

- [CP-01 / PLAN.md](CP-01_DC_Motor/PLAN.md)
- [CP-02 / PLAN.md](CP-02_Reaction_Wheel/PLAN.md)
- [CP-03 / PLAN.md](CP-03_Robotic_Arm/PLAN.md)
- [CP-04 / PLAN.md](CP-04_OpAmp_Stability/PLAN.md)
- [CP-05 / PLAN.md](CP-05_LDO_Stability/PLAN.md)

## Not part of this v1.0

Independent PLL, electronic throttle, ball-and-beam, active suspension, separate mass-spring-damper, full robot CAD, drone simulation, fully switched H-bridge and repeating the 125 W buck model. These were outside v1.0; later candidate projects (including PLL) are now recorded separately in [Engineering Mastery Hub project library](https://github.com/uqurkeles/Engineering-Mastery-Hub/blob/main/PROJECT_LIBRARY.md). They are not active merely by being listed.

## Future engineering applications

125 W buck compensation; current/speed/position loops and FOC for BLDC/PMSM; UAV attitude loops and IMU fusion. These are **transfers**, not additional mandatory work packages.
