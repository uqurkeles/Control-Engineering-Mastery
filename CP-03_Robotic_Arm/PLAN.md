# CP-03 — 2-DOF Robotic Arm Modeling & Control

**Purpose:** physically model and control two coupled robot joints and infer mechanical actuator demands. **Budget:** 3–4 h active. **Status:** NOT STARTED.

**Plant:** vertical-plane two-link revolute (2R) arm, variable end payload; joint torques `τ1,τ2` control joint angles `q1,q2` and tip `(x,y)`. Ready-made model permitted. Ideal motion actuation **only for geometry check**; torque actuation required for control experiments.

| WP | Task and required experiment | Budget |
|---|---|---|
| **CP03-WP01** | Model/import rigid links, joint axes, reference frames, mass/inertia and gravity; visually verify both joints and limits in Mechanics Explorer. | 35–45 min |
| **CP03-WP02** | Forward/inverse kinematics for 2R, reachable workspace and elbow branches; verify two reachable targets and one unreachable target. | 30–40 min |
| **CP03-WP03** | Analyze `M(q)q̈ + C(q,q̇)q̇ + g(q) = τ`; inspect gravitational and inertial coupling; use `inverseDynamics` where available. | 30–40 min |
| **CP03-WP04** | Joint PD/PID and, if useful, gravity feedforward; generate smooth reference trajectory and analyze joint/tip tracking with coupled dynamics. | 45–55 min |
| **CP03-WP05** | Compare nominal vs increased payload; report peak/RMS joint torque, peak speed, mechanical power `P=τ*qdot`, tracking error. Identify motor sizing implications. | 40–60 min |

**MATLAB within work:** `rigidBodyTree`, `getTransform`, inverse kinematics or analytic 2R alternative, `inverseDynamics`, `gravityTorque`, `trapveltraj` or equivalent; Multibody joint sensing and torque actuation.

**PASS:** valid 2R frames and motion; consistent FK/IK; nominal tracking against predeclared tolerances; two payload comparisons and torque/speed/**mechanical** power metrics; explain inter-joint coupling. Do not label mechanical power as electric input power.

**Transfer from CP-02:** Multibody and nonlinear actuation. **Later transfer:** BLDC/PMSM torque/speed demands, robot and UAV dynamics. **Next:** CP03-WP01.
