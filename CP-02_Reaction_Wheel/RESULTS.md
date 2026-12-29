# CP-02 — Reaction wheel inverted pendulum: WP01
**Status: PASS — nonlinear mathematical model and independent numerical experiment.** Assistant completed at learner's explicit request. MATLAB ode45 counterpart authored but not executed in MATLAB; numerical results below were actually computed using independent JavaScript RK4.

## Model and derivation
Coordinates: theta clockwise from upright; phi clockwise relative wheel angle; absolute wheel angular speed theta_dot+phi_dot. Motor torque u acts positively on wheel, negatively on body. Planar frictionless model, fixed hinge, rigid body, balanced solid disk, no electrical dynamics.

Jp = Jb + mw*lw^2 = 0.009 kg*m^2 (wheel translation included, spin excluded).
Jw = 0.5*mw*rw^2 = 0.000125 kg*m^2.
K = g*(mb*lb + mw*lw) = 0.4905 N*m.

Kinetic energy T = 0.5*Jp*theta_dot^2 + 0.5*Jw*(theta_dot+phi_dot)^2.
Potential energy V = K*cos(theta) (up to additive constant).
Lagrange generalized forces for coordinates (theta,phi) are (0,u): a virtual common rotation does no net motor work; a relative rotation does u*dphi work.

Coupled equations:
(Jp+Jw)*theta_ddot + Jw*phi_ddot = K*sin(theta)
Jw*(theta_ddot+phi_ddot) = u

Subtracting gives Jp*theta_ddot = K*sin(theta)-u.
With x=[theta, omega, nu], omega=theta_dot, nu=phi_dot:
theta_dot=omega
omega_dot=(K*sin(theta)-u)/Jp
nu_dot=u/Jw - omega_dot

At u=0 stationary equilibria have theta=n*pi, omega=nu=0 (arbitrary disk angle). For the reduced model, nonzero constant wheel spin is also admissible when u=0. Upright (even n) is a potential maximum and unstable; hanging (odd n) is a potential minimum, stable in the body-angle subsystem without damping (not asymptotically stable). Wheel absolute spin is constant when u=0.

## Numerical experiment
RK4 with dt=0.0005 s, repeated at 0.001 s for convergence; both speeds initially zero, u=0, duration 0.5 s. Sampled results in wp01_rk4.csv.

| Initial angle (deg) | Final body angle (deg) | Body speed (rad/s) | Relative wheel speed (rad/s) | Maximum energy drift (J) | Final angle step-halving difference (deg) |
|---:|---:|---:|---:|---:|---:|
| 0 | 0.000000 | 0.000000 | 0.000000 | 0.000e+0 | 0.000e+0 |
| 2 | 39.705749 | 5.007598 | -5.007598 | 1.028e-13 | 3.119e-9 |
| 5 | 94.404539 | 10.814629 | -10.814629 | 1.060e-12 | 5.539e-9 |

30-degree crossing time (interpolated): 0.46138 s at 2 deg, 0.33657 s at 5 deg. Exact upright stays stationary. Both perturbed trajectories depart from equilibrium. Relative wheel speed is the negative of body speed because absolute wheel spin remains zero; maximum observed absolute spin error was zero in the RK4 calculation.

Torque-reaction sign check at upright with u=+0.01 N*m: body angular acceleration -1.111111 rad/s^2, absolute wheel acceleration +80 rad/s^2, relative wheel acceleration +81.111111 rad/s^2. The check is a direct RHS evaluation, not an additional time-domain run.

Total energy E=T+V should be conserved for u=0; observed drift below 1.1e-12 J. Step-halving final-angle differences below 6e-9 deg. All WP01 physical/numerical acceptance criteria met. No claim of measured real hardware behavior.

## Reproduction
- wp01_nonlinear.m: MATLAB ode45 implementation, plots and conservation checks; not executed in MATLAB.
- wp01_rk4.js: independent numerical solver used for validation (run with Node.js).
- wp01_rk4.csv: actual computed sample trajectories.

Next: WP02 — linearization, state-space, controllability/observability, local linear-vs-nonlinear comparison.
