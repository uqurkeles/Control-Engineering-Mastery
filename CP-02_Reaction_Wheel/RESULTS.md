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

WP02–WP04 results follow.

## WP02 — Linearization and structural analysis (PASS)
Actual calculations and nonlinear integrations performed in Python/SciPy (solve_ivp RK45, rtol=1e-10, atol=1e-12). Model, state signs and parameters unchanged from WP01. MATLAB reproduction script supplied, unrun here.

At upright, derivative of sin(theta) is 1:
A = [[0,1,0],[54.5,0,0],[-54.5,0,0]], B = [0,-111.111111,8111.111111]^T.
C = [[1,0,0],[0,0,1]] (angle and relative wheel speed); D = [0,0]^T.
Eigenvalues: 0, +7.38241153, -7.38241153 1/s. Upright unstable; zero mode is constant wheel spin.
Controllability rank 3/3. Observability ranks: angle only 2/3; relative wheel speed only 3/3; angle + relative wheel speed 3/3; all states 3/3. Relative wheel speed contains information on body angle through its derivative in this ideal model; noise and parameter uncertainty make both sensors preferable in practice. Ranks evaluated with state scaling S=diag(5 deg in rad,1,100).
Uncontrolled, 0.5 s, initial speeds zero:

| Initial angle (deg) | Nonlinear final angle (deg) | Linear final angle (deg) | Max angle error (deg) | Nonlinear final speed (rad/s) | Linear final speed (rad/s) |
|---:|---:|---:|---:|---:|---:|
| 2 | 39.705749 | 40.118103 | 0.412354 | 5.00760 | 5.16269 |
| 5 | 94.404539 | 100.295257 | 5.890717 | 10.81463 | 12.90671 |
| 15 | 209.026802 | 300.885770 | 91.858968 | 14.16315 | 38.72014 |

The local model diverges beyond small angles; 15 deg case passes through large angles and is not a useful local approximation.

## WP03 — Pole placement & LQR (PASS)
Declared nominal educational targets before tuning: 5 deg initial offset, zero speeds, 4 s simulation; body remains within 6 deg, enters and remains within +/-0.1 deg in <2 s; peak commanded torque <0.25 Nm and relative wheel speed <100 rad/s. These are screening targets, not physical hardware ratings. Input not clipped here; saturation and external disturbances are WP05.
Control law u=-K*x. PP poles [-5,-6,-7] 1/s; Kpp=[-1.453500000, -0.197160550, -0.000481651].
LQR Q=diag([1/(5 deg in rad)^2,1,1/100^2]), R=100; K=[-2.504322807, -0.318777970, -0.001000000].
Selected for WP04: R=400 (4x); K=[-1.689785129, -0.221563185, -0.000500000]; poles = [[-9.053822966020714,2.613271342978721],[-9.053822966020714,-2.613271342978721],[-2.4549301454508936,0]] (real,imag).
All controllers evaluated on the nonlinear plant with identical initial states. Settling is time after which all sampled angle values remain inside +/-0.1 deg (not generic 2% stepinfo).
| Controller | Settling (s) | Peak torque (Nm) | Peak relative wheel speed (rad/s) | Peak body angle (deg) |
|---|---:|---:|---:|---:|
| PP | 1.341 | 0.126842 | 70.423 | 5.000 |
| LQR | 1.280 | 0.218543 | 66.380 | 5.000 |
| LQR_Rx4 | 1.543 | 0.147462 | 67.450 | 5.000 |
| LQR_Qthetax4 | 1.448 | 0.293100 | 69.051 | 5.000 |

PP, original LQR and R x4 LQR satisfy nominal targets. R x4 reduces peak torque relative to baseline LQR at the cost of settling time; it is selected for observer design. Qtheta x4 increases angle penalty but exceeds the nominal torque screening target and even settles more slowly due to the coupled wheel unloading mode; rejected. PP also remains a valid candidate. No universal superiority claim.

## WP04 — Luenberger observer (PASS)
Measure y=[theta,nu] plus optional deterministic sinusoidal sensor perturbations. Initial true state [5 deg,0,0]; estimate [0,0,0]. Observer h_dot=A*h+B*u+L*(y-C*h); u=-Kselected*h drives the nonlinear plant.
L=[[33,0],[324.5,0],[-54.5,16]]. Observer poles [-18,-15,-16] 1/s; full system stable locally. For the ideal linear model separation principle applies, but nonlinear convergence checked by experiment, not claimed globally.
Noise: angle 0.1 deg amplitude at 17 Hz, relative wheel speed 0.5 rad/s amplitude at 23 Hz. RMS errors over t>=1 s. Acceptance thresholds: same nominal control targets, plus RMS angle <0.1 deg, body speed <0.05 rad/s and relative wheel speed <0.2 rad/s.
| Case | Body settling (s) | Peak torque (Nm) | Peak relative wheel speed (rad/s) | RMS angle (deg) | RMS body speed (rad/s) | RMS wheel speed (rad/s) |
|---|---:|---:|---:|---:|---:|---:|
| clean | 1.549 | 0.165213 | 96.252 | 0.000001 | 2.9439e-7 | 2.9083e-8 |
| noisy | 1.555 | 0.165848 | 96.096 | 0.021426 | 3.6667e-3 | 3.8917e-2 |

Angle estimation error enters +/-0.1 deg at 0.329 s (clean), 0.335 s (noisy); all verification assertions passed. Noise is illustrative deterministic injection, not measured sensor noise or a stochastic robustness certification.

## WP02–04 reproduction
- wp02_04_verify.py: Python/SciPy solver, rank and stability checks, validation assertions.
- wp02_04_metrics.json: computed metrics including poles, gains and errors.
- wp02_04_traces.csv: actual downsampled simulation trajectories (10 Hz WP03–04, 20 Hz WP02).
- wp02_04_control.m: MATLAB counterpart (requires Control System Toolbox); not executed in MATLAB here.
- WP05 remains: Simscape Multibody, physical-model validation, external disturbance and actuator limits; do not claim hardware or Multibody results yet.
