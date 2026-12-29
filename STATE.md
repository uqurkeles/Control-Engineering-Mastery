# STATE — Applied Control Engineering

**Updated:** 2026-12-29 (Europe/Istanbul)  
**Program version:** 1.0  
**Overall:** 0 / 24 work packages fully verified; 0 / 5 projects completed. CP01-WP01 study finished, formal SS verification pending; WP02 in progress.  
**Current work:** **CP01-WP02.04 — Root Locus**.

| Project | Status | Fully verified WPs | Next |
|---|---|---:|---|
| CP-01 DC Motor | IN PROGRESS | 0/6 | CP01-WP02.04 |
| CP-02 Reaction Wheel | NOT STARTED | 0/5 | CP02-WP01 |
| CP-03 Robotic Arm | NOT STARTED | 0/5 | CP03-WP01 |
| CP-04 Op-Amp | NOT STARTED | 0/4 | CP04-WP01 |
| CP-05 LDO | NOT STARTED | 0/4 | CP05-WP01 |

## CP-01 checkpoint

| Work | Status / evidence |
|---|---|
| WP01 Mathematical Modeling | Study completed; voltage-to-speed TF executed and cross-checked against analytical DC gain. Earlier inductance/pole sweep covered. State-space equivalence and doubled-inertia MATLAB outputs not supplied; formal verification pending, not a blocker to WP02. |
| WP02.01 Step Response | PASS — observed MATLAB results for 12 V, TL=0: DC gain 18.5185 (rad/s)/V; 222.2222 rad/s, 2122.1 rpm; rise 0.1525 s, settling 0.2759 s, OS 0%. |
| WP02.02 Impulse Response | PASS — observed MATLAB results: unit voltage impulse peak 216.1892 rad/s, t_peak 0.0148 s (sampled). |
| WP02.03 Pole-Zero Analysis | Covered; user code already calls pzmap, pole, damp. Independent analytical check: poles -14.4753, -186.5247 1/s; no finite zeros; dominant -14.4753 1/s; 4/abs(p_dom)=0.27633 s (0.16% difference from observed settling time). User numeric pole/damp output not supplied; do not repeat the analysis. |
| WP02.04 Root Locus | NEXT |
| WP02.05 Frequency Response | Pending |
| WP02.06 Nyquist Analysis | Pending |
| WP03–WP06 | Pending |

## Model and artifacts
- Educational motor (not manufacturer data): 12 V, R=2 ohm, L=10 mH, Kt=Ke=0.05 SI, J=1e-4 kg*m^2, b=1e-4 N*m*s/rad.
- User's actual submitted MATLAB script: [wp02_analysis.m](CP-01_DC_Motor/wp02_analysis.m).
- Observed versus independently calculated results: [RESULTS.md](CP-01_DC_Motor/RESULTS.md).
- Prior model scripts: parameters.m, wp01_model.m.

## Next session
1. Resume directly at **WP02.04 Root Locus** using existing G. No rebuilding or repeated step/impulse/pole analysis.
2. Learner performs P-feedback root-locus experiment; then Bode/margins and Nyquist.
3. When convenient in later model validation, confirm the outstanding WP01 SS equivalence/inertia evidence; no repeat of completed study.
4. Update STATE.md and append SESSION_LOG.md after each task/lesson, including partial checkpoints. Save user-submitted code and actual numeric outputs.
5. Give tasks, physical context, parameters, and acceptance criteria; learner writes code and derives results. Give hints before solutions unless explicitly requested.

**Elapsed active time:** not measured.
