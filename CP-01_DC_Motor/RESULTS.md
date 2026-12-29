# CP-01 — Results and evidence

Model: illustrative 12 V brushed DC motor, zero external load unless stated; R=2 ohm, L=10 mH, Kt=0.05 Nm/A, Ke=0.05 V/(rad/s), J=1e-4 kg*m^2, b=1e-4 N*m*s/rad. Ideal linear model; results are simulations, not physical measurements.

## WP02.01 — Step response (user MATLAB output)

| Metric | Observed |
|---|---:|
| DC gain | 18.5185 (rad/s)/V |
| Speed, 12 V | 222.2222 rad/s |
| Speed, 12 V | 2122.1 rpm |
| Rise time (10–90%) | 0.1525 s |
| Settling time (2%) | 0.2759 s |
| Overshoot | 0% |

DC steady-state speed independently checked from Kt*Va/(R*b+Kt*Ke). PASS.

## WP02.02 — Unit impulse response (user MATLAB output)

| Metric | Observed | Independent calculation |
|---|---:|---:|
| Peak speed for 1 V*s impulse | 216.1892 rad/s | 216.18978 rad/s |
| Peak time | 0.0148 s | 0.014857 s |

PASS; sampled time grid accounts for minor difference.

## WP02.03 — Pole-zero analysis

User code includes pzmap(G), pole(G), damp(G). Exact numeric output was not submitted. Independent calculations from the submitted TF, not additional MATLAB runs:

- Poles: -14.475294 and -186.524706 1/s.
- No finite zeros; stable, overdamped response.
- Dominant pole: -14.475294 1/s.
- Dominant-pole 2% settling estimate: 0.276333 s, approximately 0.16% above the reported MATLAB 0.2759 s.

Study covered; no repeat required.

## Outstanding verification
WP01 state-space / transfer-function numerical equivalence and doubled-inertia MATLAB output not yet supplied. Prior inductance/pole study was completed in conversation. These details remain optional for later verification; do not repeat the project automatically.

## Learner-directed closeout (2026-12-29)
The learner requested to count WP01–WP06 as completed for study progression and move to CP-02. No new outputs were supplied for WP02.04–06 or WP03–06; their experiment results and acceptance criteria are not independently verified. Study closure is not a technical PASS. All existing actual data above remains unchanged.
