# STATE — Applied Control Engineering

**Updated:** 2027-01-01 (Europe/Istanbul)  
**Program version:** 1.0  
**Repository-tracked study progression:** 19 / 24 WPs completed or closed for progression (79.2%); 4 / 5 projects closed for progression.  
**Formal verification:** 8 / 24 WPs fully verified; 0 / 5 projects formally passed. CP-01 closed at learner's explicit direction; CP-02 numerical track completed, actual Simscape validation pending.  
**Current work:** **CP05 study closed — proceed to the separate 125 W Buck Converter project when ready**. Reading-only projects are not newly documented here at the learner’s request.
**Selectable project pool:** [Engineering Mastery Hub — PROJECT_LIBRARY.md](https://github.com/uqurkeles/Engineering-Mastery-Hub/blob/main/PROJECT_LIBRARY.md) preserves CP01–CP34 (29 future candidates) across engineering disciplines. Future candidates have no assigned working repo until selected. No additional project is active; choose any candidate when the learner requests it. IDs do not imply execution order. Original 24-WP metrics remain unchanged.

| Project | Study status | Closed WPs | Next |
|---|---|---:|---|
| CP-01 DC Motor | CLOSED BY LEARNER (not fully verified) | 6/6 | None |
| CP-02 Reaction Wheel | NUMERICAL TRACK CLOSED (Multibody pending) | 5/5 | Optional Simscape check |
| CP-03 Robotic Arm | NOT TRACKED (reading-only) | 0/5 recorded | None |
| CP-04 Op-Amp | STUDY CLOSED (WP04 PM PASS, LOAD OS FAIL) | 4/4 | None |
| CP-05 LDO | STUDY CLOSED (educational model; partial verification) | 4/4 | None |

## CP-01 closeout
- Learner explicitly requested to count WP01–WP06 as completed for progression and move on. Do not reinterpret this as proof of execution or a technical PASS.
- WP02.01 and WP02.02 actual MATLAB output verified; WP02.03 analytical check and user code recorded. WP01 formal state-space/inertia verification and WP02.04–06/WP03–06 experiment outputs not supplied.
- Existing evidence and user script retained in [CP-01 results](CP-01_DC_Motor/RESULTS.md). No fabricated results or additional MATLAB/Simulink artifacts.
- Do not reassign CP-01 unless learner requests it; missing evidence remains available for optional later verification.

## CP-02 checkpoint
- WP01 PASS (assistant-completed on learner request): derived nonlinear model, equilibria and reaction torque signs. Jp=0.009 kg*m^2, Jw=0.000125 kg*m^2, K=0.4905 N*m.
- Actual independent RK4 experiments (not MATLAB execution): initial angles 0/2/5 deg at u=0 reach 0/39.705749/94.404539 deg at 0.5 s. Max energy drift <1.1e-12 J; step-halving error <6e-9 deg.
- Artifacts: [RESULTS.md](CP-02_Reaction_Wheel/RESULTS.md), wp01_nonlinear.m (MATLAB ode45 counterpart, unrun in MATLAB), wp01_rk4.js, wp01_rk4.csv.
- WP02–WP04 PASS (assistant-completed, actual SciPy numerical verification, MATLAB counterpart authored but unrun): controllability rank 3; observability ranks 2/3/3/3; open-loop poles 0,+/-7.3824. Full-state PP and LQR stabilize nonlinear plant; selected LQR R=400, torque 0.14746 Nm and settling 1.543 s. Observer with noisy angle/speed measurements stabilizes with 1.555 s settling and peak torque 0.16585 Nm; RMS angle estimation error 0.02143 deg after 1 s. See RESULTS.md and wp02_04_* artifacts.
- WP05 numerical PASS: five actual coupled rigid-body RK4 tests with torque saturation, speed governor, external torque pulse and noisy observer. Combined peak applied torque 0.15 Nm, peak relative wheel speed 96.769 rad/s, final settling at 3.800 s. URDF XML/inertia checked; import/controller wiring/Mechanics Explorer not actually run (MATLAB unavailable). See wp05_* files and WP05_MULTIBODY.md. WP05 closed for study progression, not a full technical PASS.
- **Next: CP03-WP01** 2R physical model; do not repeat CP-02 unless learner requests optional Simscape verification.
- No swing-up; local upright stabilization only.

## CP-04 checkpoint
- WP01 PASS (unloaded linear model): learner submitted the first-order open-loop MATLAB model with A0=1e5, GBW=1 MHz, Ro=50 ohm, beta=1; dominant pole, Bode, margin, pole, dcgain and bandwidth code reviewed for consistency. Closed-loop code and four MATLAB plots subsequently supplied; margin plot explicitly shows GM=Inf, PM=90 deg, gain crossover 6.28e6 rad/s. Step response monotonic; new screenshot confirms microsecond scale; numeric command-window output pending.
- [Study report v1.1](CP-04_OpAmp_Stability/Documentation/Study_Report.qmd) presents the full experiment progression with 29 figures, including 17 actual MATLAB/LTspice plot panels, 8 redrawn vector circuit schematics, 3 new analytical/log-based plots and the existing analytical Bode plot. Figure provenance is recorded in Documentation/Figures/SOURCES.md. An independent Pandoc/Typst A4 PDF preview was generated and reviewed. The Quarto CLI was not available for an exact Quarto preview.
- LTspice open-loop and voltage-follower AC verified from learner plots: 1 Hz closed-loop gain -86.858466 µdB; 992.07788 kHz magnitude -2.9760653 dB, phase -44.770988 deg; low-frequency group delay 159.14841 ns. Open-loop 10 Hz gain 96.989835 dB, phase -44.99911 deg.
- LTspice transient PASS: PWL 0–100 mV in 1 ns; rise time approximately 349.58 ns (cursor thresholds approximate), settling approximately 625.21 ns from step onset (98.029 mV), output 99.998653 mV at 2 µs, no visible overshoot. Matches analytical model. Learner source upload received and organized; evidence remains screenshots; restored source not rerun.
- WP02.1 PASS (unloaded): learner inserted DC 0 / AC 1 source in feedback, set input AC 0, plotted -V(out)/V(fb). Graph approximately 100 dB low-frequency gain, 1 MHz crossing, phase approaches -90 deg. Consistent with MATLAB; exact cursor values not supplied.
- WP02.2 analytical model and reported AC reading verified for 10 nF: second pole 318.31 kHz; reported cursor 525.49 kHz, -0.1227 dB, -148.79 deg; approximate PM 31.21 deg. Exact analytical crossover 521.215 kHz, PM 31.414 deg; closed-loop damping 0.2821, natural frequency 3.545e6 rad/s. Loaded transient screenshot received: 1 us input ramp, peak 122.66173 mV at 1.5242881 us, ~22.66% overshoot; ringing confirmed. Analytical ramp peak 122.662 mV at 1.526 us. Corrected 1 ns transient verified: 139.16112 mV at 971.52429 ns (cursor slightly after peak), 98.07689 mV at 3.9028476 us, visible ringing interval ~1.85 us. Analytical peak 139.701 mV at 0.924 us, overshoot 39.70%, exact step settling 3.886 us; predicted value at first cursor 139.1615 mV. WP02.3 PASS.
- WP02.4 PASS: learner AC and transient sweep screenshots for 100 pF, 1 nF, 10 nF, 100 nF; consistent with analytical PM 88.20/73.26/31.41/10.20 deg and OS 0/0.20/39.70/75.47%. Values analytical, not cursor readings; 100 nF not settled at 10 us. WP02 PASS.
- WP03.1–2 theory checked; WP03.3 AC sweep received: Riso 1 mΩ/10/22/47/100/220 Ω, 10 nF, feedback before Riso. Analytical PM 31.41/45.47/58.44/74.92/85.68/89.07 deg, screenshot trends consistent; no exact cursors. Nominal transient sweep subsequently verified.
- WP03 PASS for nominal linear model: learner 20 us transient plots OUT and LOAD; analytical 47 Ω selected with PM 74.92°, LOAD OS 1.50%, rise 0.971 us, settling 1.478 us, bandwidth 352.43 kHz. Individual cursor measurements not supplied; trends verified visually.
- WP03 heavy-load extension: corrected 4-case transient plot (10/100 nF, 1 mΩ/47 Ω) verified. 100 nF uncompensated rings with ~175 mV peak; compensated LOAD monotonic. Analytical PM 87.95°, OS 0%, settling 18.03 us for 100 nF/47 Ω. Dedicated heavy-load AC plot not supplied; analytical PM retained and duplicate sweep waived by learner.
- WP04.1 PASS: LT1001 model, ±15 V, 1 V input, 47 Ω, 2 kΩ/10 nF. Actual .op: OUT 0.999999 V, LOAD 0.977038 V, load current 0.488519 mA; 22.96 mV DC drop agrees with divider. Datasheet nominal values reviewed.
- WP04 LC injection: corrected 1 TF capacitor leakage with Rpar=1T and 1 TH inductor Rser=0. Single-feedback cursor near crossover 510.81 kHz, +0.295 dB, phase -129.26°, approximate PM 50.74°. Dual feedback Rf=10 kohm, Cf=1 nF, Riso=47 ohm corrects LOAD to 0.999999 V, OUT 1.0235 V.
- WP04 compensation: Riso sweep with Cf=1 nF failed PM ≥60°. Cf sweep at Riso=100 ohm selected 100 pF: measured crossover 539.51 kHz, PM 72.32° (converted negative-real phase log from dB). Final Rf=10 kohm, RL=2 kohm, CL=10 nF; 27°C model. Small/large step LOAD overshoot approximately 32%/15% from screenshots, both above 10% target; no sustained oscillation visible in 50 us. Slew-rate effect observed qualitatively, not independently measured. WP04 study closed, not formal PASS. No PVT/hardware validation. Four learner ASC files uploaded in 7d3e5d1, statically reviewed; no rerun. Noise gain alternative discussed, not implemented.
- Next: CP05-WP01. No repeat CP04 unless requested. Source index and report updated. No experiment or study-status changes in v1.1.

## CP-05 checkpoint
- WP01.1 nominal DC operating point PASS (5 V to 3.3 V, nominal 100 mA, target ±1%). Educational level-1 PMOS P_PASS: VTO=-1 V, KP=0.25 A/V², LAMBDA=0.02 1/V, W=L=1 µm, source/body at VIN. R1=17.5 kohm, R2=10 kohm, RL=33 ohm, Cout=10 µF, Vref=1.2 V. Behavioral error amplifier Vgate=limit(Vin+1000*(Vfb-Vref),0,Vin). PMOS inverts, hence FB is the amplifier positive input and REF the negative input.
- Actual learner LTspice .op screenshot: VOUT=3.29483 V, VFB=1.19812 V, VGATE=3.12061 V, load current=99.8434 mA, source current=99.9635 mA, divider current=119.812 µA. Output error -5.17 mV (-0.157%). VSG=1.87939 V, VSD=1.70517 V, overdrive=0.87939 V: saturation; square-law prediction incl. channel-length modulation 99.9625 mA. No independent LTspice rerun. ASC uploaded in 073921c.
- WP01.2 input sweep screenshot verified: .dc V1 2.5 5.5 0.01; fixed 33 ohm load. VOUT rises during dropout, levels near 3.3 V; gate clamped at 0 V, releases near VIN≈3.46 V; VSG follows VIN up to knee then falls toward ~1.88 V. Analytic 1% target threshold VOUT=3.267 V at VIN≈3.43507 V, VIN−VOUT≈168.07 mV; calculated gate-release boundary 3.45811 V. Exact sweep cursor/measure outputs pending; line regulation not yet quantified. Raw screenshots and interpretations saved under CP-05_LDO_Stability/Evidence/README.md. WP01 remains partial; no change to WP totals.

- WP01 PASS (educational DC model): combined VIN/RL sweep actual log confirms dropout 17.603/85.777/168.074/247.435 mV for 330/66/33/22 ohm. Nominal 33 ohm analytical 168.07348 mV matches measurement. Line regulation (4–5.5 V) 7.470/16.689/66.916/217.438 µV/V; at 5 V load regulation 2.192 mV across 10–150 mA nominal, effective output resistance 15.68 milliohm. Nominal calculated load efficiency 65.82%, PIN 499.816 mW, PLOAD 328.967 mW, difference 170.849 mW. All regulated points meet ±1% target. LEVEL=1 model dimensions warnings recorded; not a calibrated semiconductor model. Raw screenshots and log saved in Evidence; ASC uploaded in 073921c.

- WP02 core AC objective verified: Rg=15.915 kohm, Cgate=100 nF, Cout=10 uF, RL=33 ohm; approximate two poles 100 Hz/513.64 Hz; measured crossover 11.442 kHz and PM 3.262 degrees. Negative real phase log decoded as -10^(dB/20), not its displayed 180-degree complex argument. MATLAB counterpart not executed, so full formal scope remains partial.
- WP03: ESR sweep 1 milliohm to 10 ohm. At 2.2 ohm, nominal 100 mA PM 70.21 degrees but 10 mA nominal load PM 48.36 degrees. 20-case sweep selected 3.3 ohm (smallest tested candidate satisfying all four loads, worst PM 64.25 degrees). Cout fixed at 10 uF.
- WP04: large load steps initially produce large droop/overshoot due to slow gate RC and limiter saturation. Gate sweep 100/10/1 nF, selected 1 nF at ESR 3.3 ohm. Final AC crossover 0.858–2.881 MHz, PM 90.12–90.35 degrees across four resistor loads in educational model. Final 10–100 mA current step measured 3.070708 V min and 3.514339 V max, undershoot 225.773 mV and overshoot 219.509 mV relative to pre-step values. No exact settling metric or transient target. Real LDO model, Cout sweep, 150 mA worst-case load transient and PVT/hardware validation not done.
- CP05 study closed for progression, not a formal full-project PASS. [Study report](CP-05_LDO_Stability/Documentation/Study_Report.qmd), [results](CP-05_LDO_Stability/RESULTS.md), [11 ASC index](CP-05_LDO_Stability/SIMULATION_FILES.md), 19 figures and supplied log tables. No new LTspice run or edits to ASC sources. Formal count remains 8/24 (WP02–04 original scope not fully executed). Next: separate 125 W Buck Converter project; CP03 remains reading-only at learner request.

## Workflow
- Read this state, MASTER_PLAN.md and active PLAN.md before starting.
- Give tasks, physical context, parameters and acceptance criteria; learner writes code/derives results. Hints before complete solutions unless explicitly requested.
- Update STATE.md and append SESSION_LOG.md after every task/lesson; save actual artifacts/results. Distinguish study closure from verified technical PASS.

**Elapsed active time:** not measured.
