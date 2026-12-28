# CP-02 — Reaction Wheel Inverted Pendulum

**Purpose:** stabilize an inherently unstable nonlinear system around its upright equilibrium. **Budget:** 3–4 h active. **Status:** NOT STARTED.

**Plant:** hinged pendulum body + reaction wheel. Input: motor torque; outputs: body angle, angular speed and wheel speed. Rotation conventions and motor counter-torque must be explicitly defined. **Swing-up excluded**; design is for local upright stabilization.

| WP | Task and required experiment | Budget |
|---|---|---|
| **CP02-WP01** | Specify coordinates, masses/inertias and reaction torque; nonlinear equations and upright equilibrium. Demonstrate uncontrolled falling from a small perturbation. | 35–45 min |
| **CP02-WP02** | Linearize at upright; derive `A,B,C,D`, eigenvalues and controllability/observability for declared sensor set. Compare linear vs nonlinear at small/large angles. | 30–40 min |
| **CP02-WP03** | Pole placement and LQR using identical initial conditions; compare body angle, motor torque and wheel speed. Explain `Q/R` tradeoffs. | 40–50 min |
| **CP02-WP04** | Create Luenberger observer for an observable configuration; compare estimated vs true state with initial error and modest sensor noise. Adjust sensor choice if necessary. | 25–35 min |
| **CP02-WP05** | Build or adapt simple Simscape Multibody model; connect controller; demonstrate local stabilization, disturbance torque and torque/wheel-speed limits; view 3D motion. | 50–70 min |

**MATLAB within work:** `eig`, `ctrb`, `obsv`, `rank`, `place`, `lqr`; Simulink initial conditions/solver; Simscape Multibody Revolute Joint, actuation/sensing, Mechanics Explorer.

**PASS:** uncontrolled unstable equilibrium demonstrated; correct controllability/observability evaluation; LQR vs pole placement comparison under equal conditions; nonlinear plant locally stabilizes; at least one disturbance/actuator-limitation experiment; observer validated for an observable sensor arrangement.

**Transfer from CP-01:** state-space foundation, performance measurement and actuator limits. **To CP-03:** nonlinear physics and Multibody joint concepts. **Next:** CP02-WP01.
