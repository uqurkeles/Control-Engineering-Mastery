# CP-02 — Reaction Wheel Inverted Pendulum

**Purpose:** stabilize an inherently unstable nonlinear system around its upright equilibrium. **Budget:** 3–4 h active. **Status:** NUMERICAL TRACK CLOSED — WP01–WP04 PASS (independent numerical verification; MATLAB scripts unrun); WP05 numerical PASS, actual Multibody verification pending.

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

**Transfer from CP-01:** state-space foundation, performance measurement and actuator limits. **To CP-03:** nonlinear physics and Multibody joint concepts. **Next:** CP03-WP01; optional Simscape verification in WP05_MULTIBODY.md.

## WP01 baseline — educational planar model
Selected example parameters, not measured hardware data:

| Quantity | Symbol | Value |
|---|---|---:|
| Pendulum body mass, excluding wheel | m_b | 0.25 kg |
| Body COM distance from pivot | l_b | 0.12 m |
| Body inertia about pivot, excluding wheel | J_b | 0.005 kg*m^2 |
| Wheel mass | m_w | 0.10 kg |
| Wheel center distance from pivot | l_w | 0.20 m |
| Wheel radius (solid disk approximation) | r_w | 0.05 m |
| Gravitational acceleration | g | 9.81 m/s^2 |

- Body angle theta is measured from upright, clockwise positive. Relative wheel angle phi is clockwise positive relative to the body. Wheel absolute angular velocity is theta_dot + phi_dot.
- Motor torque u is positive on the rotor and acts with equal opposite torque on the body. Ideal rigid body/disc, fixed frictionless pivot, frictionless wheel bearing, no electrical motor dynamics for now.
- Include wheel center translation inertia in body-side pivot inertia; model wheel spin inertia separately (do not double-count). Derive from the given dimensions and masses.
- State for initial nonlinear simulation: body angle, body angular speed, relative wheel angular speed; wheel orientation not needed for this symmetric rotor.
- Learner derives equations and equilibrium, implements MATLAB ODE model (ode45), simulates u=0 at theta(0)=0, 2, 5 degrees, both speeds initially zero. Use radians and 0.5 s observation interval; plot body angle and relative wheel speed. At upright, no motion at exact zero; with nonzero perturbation, observe departure from upright. No controller yet.
- WP01 acceptance: correct torque-reaction signs and inertia treatment, stationary ideal equilibria, uncontrolled instability shown for small nonzero angles. Distinguish simulation evidence from mathematical predictions.
- Keep the linearization and controller design for WP02 and WP03 respectively.

## WP01 completion
Completed by assistant at learner request. See RESULTS.md, wp01_rk4.csv and code artifacts for verified numerical evidence; MATLAB ode45 script is provided for reproduction but has not been executed in MATLAB.

## WP02–WP04 completion
See RESULTS.md and wp02_04_* artifacts for executed SciPy results and unrun MATLAB counterpart. Selected controller LQR with R=400 and observer with angle + relative wheel speed sensors. WP05 must still address Multibody and disturbance/limits; use these existing gains and model as the starting point.

## WP05 completion / limitation
Coupled rigid-body numeric verification passed, including disturbances and actuator limits. URDF prepared and XML/inertia validated. Actual Simscape Multibody import/actuation/Mechanics Explorer not executed because MATLAB is unavailable here; the project is closed for study progression, not a full technical Multibody PASS. See RESULTS.md and WP05_MULTIBODY.md.
