# CP-04 — Op-Amp Stability & Compensation

**Purpose:** connect classical loop stability with realistic analog electronics. **Budget:** 1–2 h active. **Status:** IN PROGRESS — WP01 open-loop MATLAB code reviewed; closed-loop and LTspice pending.

**Plant:** realistic manufacturer SPICE model, or justified finite-gain/GBW/output-impedance op-amp; voltage follower or non-inverting amplifier driving capacitive load `CL`.

| WP | Task and required experiment | Budget |
|---|---|---|
| **CP04-WP01** | Select op-amp/model and feedback path; define open-loop gain, feedback factor and **loop gain**; MATLAB simple pole model. Distinguish loop gain from closed-loop amplifier gain. | 15–25 min |
| **CP04-WP02** | LTspice correct loop-injection AC analysis preserving DC operating point; sweep capacitive load; compare crossover/phase margin and transient step ringing. | 20–35 min |
| **CP04-WP03** | Add suitable isolation resistor or compensation feedback network; define feedback pickup point correctly; compare phase margin, settling, overshoot and bandwidth. | 20–35 min |
| **CP04-WP04** | Summarize nominal/high-CL/compensated data; separate small-signal stability from large-signal slew-rate behavior. | 5–15 min |

**PASS:** credible amplifier model and loop definition; load-induced loss of margin/ringing; justified compensation with improved stability and its tradeoff. **Do not force oscillation** if model remains stable. Unmeasured PM is not to be invented.

**Transfer from CP-01:** Bode, crossover, stability margins and overshoot. **To CP-05:** loop injection and analog compensation. **Next:** CP04-WP01.

**Study notes:** [Quarto + Typst report](Documentation/Study_Report.qmd). Update after substantive learner work and distinguish analytical reference from actual simulation output.
