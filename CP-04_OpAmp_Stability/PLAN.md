# CP-04 — Op-Amp Stability & Compensation

**Purpose:** connect classical loop stability with realistic analog electronics. **Budget:** approximately 2–3 h active after scope refinement. **Status:** STUDY CLOSED — WP01–WP03 PASS (nominal linear model); WP04 experiments completed, PM target met, LOAD overshoot target not met (not formal PASS).

**Plant:** realistic manufacturer SPICE model, or justified finite-gain/GBW/output-impedance op-amp; voltage follower or non-inverting amplifier driving capacitive load `CL`.

| WP | Task and required experiment | Budget |
|---|---|---|
| **CP04-WP01** | Select op-amp/model and feedback path; define open-loop gain, feedback factor and **loop gain**; MATLAB simple pole model. Distinguish loop gain from closed-loop amplifier gain. | 15–25 min |
| **CP04-WP02** | LTspice correct loop-injection AC analysis preserving DC operating point; sweep capacitive load; compare crossover/phase margin and transient step ringing. | 20–35 min |
| **CP04-WP03** | Isolation-resistor compensation on the educational model; compare OUT and LOAD, nominal and 100 nF heavy load. Heavy-load transient is verified; analytical AC reference retained without requiring a duplicate sweep. | 20–35 min |
| **CP04-WP04** | New experiment: manufacturer SPICE model, DC bias-preserving LC/differential loop break as appropriate; dual-feedback compensation for DC-load regulation and capacitive-load stability; distinguish small-signal response from slew rate. No repeat of educational-model sweeps. | 30–60 min |

**PASS:** credible amplifier model and loop definition; load-induced loss of margin/ringing; justified compensation with improved stability and its tradeoff. **Do not force oscillation** if model remains stable. Unmeasured PM is not to be invented.

**Transfer from CP-01:** Bode, crossover, stability margins and overshoot. **To CP-05:** loop injection and analog compensation. **Next:** CP05-WP01.

**Local organization:** WP01_Modeling, WP02_Loop_Gain, WP03_Compensation and WP04_Verification (LTspice sources in each WP). Worst-case sweeps belong to WP03; WP04 starts only with new real-model/dual-feedback work. Preserve existing sources and simulation evidence; avoid duplicate schematics.

**Study notes:** [Quarto + Typst report](Documentation/Study_Report.qmd). Update after substantive learner work and distinguish analytical reference from actual simulation output.

**Source index:** [SIMULATION_FILES.md](SIMULATION_FILES.md). Learner-uploaded circuits audited and corrected; restored source files have not been rerun in LTspice.
