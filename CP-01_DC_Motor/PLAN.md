# CP-01 — DC Motor Modeling, Identification & Control

**Purpose:** from physical motor equations to validated classical/digital speed control. **Budget:** 3–4 h active. **Status:** CLOSED BY LEARNER — study progression only; full verification not completed.

**Plant:** constant-field brushed DC motor, voltage input `Va`, angular-speed output `ω`; load torque `TL` as disturbance; motor current observed. Simple voltage actuator with saturation; **no switched H-bridge**.

Equations:
```text
Va = R*i + L*di/dt + Ke*ω
J*dω/dt = Kt*i - b*ω - TL
G(s) = ω(s)/Va(s) = Kt / ((L*s+R)*(J*s+b) + Kt*Ke)  [TL=0]
```

| WP | Task and required experiment | Budget |
|---|---|---|
| **CP01-WP01** | Define parameters/units; derive `tf` and `ss`; analyze physical poles and time constants. Save `parameters.m` and model/script. | 25–35 min |
| **CP01-WP02** | `step`, `stepinfo`, poles/zeros, `rlocus`, `bode`, `margin`, `nyquist`; interpret open-loop and P-feedback behavior physically. | 30–40 min |
| **CP01-WP03** | Build/adapt a Simscape Electrical motor; log voltage, current, speed, load torque; compare speed response with transfer-function model **at identical parameters**. | 30–40 min |
| **CP01-WP04** | Produce excitation data (steps/multilevel/PRBS), separate training and validation datasets; estimate TF/grey-box, compare prediction/residuals. Synthetic model data is not real motor measurement. | 25–35 min |
| **CP01-WP05** | Set transient/steady-state targets **before tuning**; P/PI/PID comparison; reference and load steps; voltage saturation, anti-windup on/off. | 45–55 min |
| **CP01-WP06** | Convert chosen controller to discrete time, compare two sampling periods, verify transients/stability; final concise results and competency check. | 25–35 min |

**MATLAB within work:** `tf`, `ss`, `pole`, `zero`, `step`, `stepinfo`, `rlocus`, `bode`, `margin`, `nyquist`, `feedback`, `pidtune`, `lsim`, `c2d`; `iddata`/`tfest` if licensed, otherwise suitable least-squares approach. Simulink Scopes/Data Inspector and Simscape electrical/physical signal conversion.

**PASS:** parameters and units recorded; TF and Simscape **nominal steady speed** within ~5% for equal assumptions (explain mismatch); separately validated identification; stable speed controller with near-zero nominal PI steady-state error and specified overshoot/settling; load step, saturation and anti-windup shown; continuous vs discrete comparison done.

**Transfer:** modeling → classical analysis → controller tuning → verification. CP-02 should *not* reteach Bode/PID fundamentals. **Next:** CP02-WP01. CP-01 is not to be repeated unless the learner requests it; see RESULTS.md for evidence gaps.
