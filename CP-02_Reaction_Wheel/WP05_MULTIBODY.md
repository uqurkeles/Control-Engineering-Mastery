# WP05 — Simscape Multibody handoff and validation checklist
## Status
Numerical coupled-mass-matrix tests are complete and passed. MATLAB/Simscape Multibody is unavailable in the execution environment, so URDF import, compiled Simscape network, and Mechanics Explorer are NOT verified. The URDF is an original geometry/inertia handoff; it is not an executed SLX or proof of matching Simscape output.

## Import and assemble
1. Import wp05_reaction_wheel.urdf with the installed Simscape Multibody URDF import workflow (MATLAB command to try locally: `smimport('wp05_reaction_wheel.urdf')`). Save the imported model. Confirm the root base is rigidly attached to World Frame; insert a weld if required.
2. Gravity vector: [0 0 -9.81] m/s^2. World up +Z; both revolute axes +Y (positive theta rotates up toward +X). Body pivot at z=0, wheel joint at z=0.2 m. No joint damping or friction.
3. Inertia validation: body COM z=0.12, m=0.25, Iyy(COM)=0.0014 kg*m^2; parallel-axis Iyy about pivot=0.005 kg*m^2. Wheel m=0.1, axial Iyy=0.000125 kg*m^2. Imported drive must preserve inertias rather than infer from decorative visual solids.
4. Force actuation: apply commanded torque u to wheel_spin revolute joint, motion computed by dynamics; apply disturbance d as joint torque at pivot (positive about +Y). Do not prescribe body or wheel motion. Sense body angle, body relative-to-base angular velocity, and wheel relative-to-body angular velocity.
5. Initial targets: body angle 5 deg, both joint velocities zero, wheel angle arbitrary. Check positive torque u produces initial body acceleration opposite wheel acceleration.
6. Use 1 ms sampled LQR + observer from WP04. Feed the observer the *actual* applied wheel torque after saturation/governor. Noise injection: angle 0.1 deg sine at 17 Hz; wheel speed 0.5 rad/s sine at 23 Hz. Torque/speed governor is defined in wp05_verify.py. Use ideal measured relative wheel speed for limiter in this educational experiment (separate from noisy observer measurement).
7. Run 6 s, compare nominal and pulse cases against wp05_traces.csv; pulse +0.02 Nm at pivot from 2.0 to 2.15 s. Test tighter torque limit 0.12 Nm and speed limit 60 rad/s separately, combined 0.15 Nm/100 rad/s with disturbance.
8. Check physical pose and unrestricted joints in Mechanics Explorer. Compare angle, torque and relative wheel speed with independent results; verify torque sign and inertias if discrepancies. Proposed reproduction tolerance: angle settling time within 5% and peak torque/speed within 5% for identical algorithm, solver, sampling, initial state and noise. Do not mark Multibody verified until actual output is available.

## Geometry/replay
The supplied URDF was XML-parsed and checked against analytical planar inertias and gravity coefficient; no import was executed. Geometric visual shapes are illustrative; unused transverse inertias are chosen positive physically admissible values, not measurements. wp05_replay.m plots the actual CSV and replays 3D pose (relative wheel angle integrated from 50 ms saved samples; visualization approximate), not an imported Multibody network.

## Limits
Torque and wheel speed envelopes are illustrative simulation targets, not real motor ratings. The governor uses a 0.2 rad/s safety margin and a bounded disturbance assumption, checks instantaneous predicted acceleration each sample; the tested peak limits are sampled observations, not a global inter-sample or robustness guarantee. No swing-up, motor electrical dynamics, friction, collision, or thermal model.
