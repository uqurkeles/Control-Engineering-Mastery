# CP-05 — LDO Modeling & Stability

**Purpose:** understand regulator DC operation, loop dynamics and real component selection. **Budget:** 2–3 h active. **Status:** STUDY CLOSED — educational DC and AC results verified; original full scope partially verified.

**Plant:** reference + error amplifier + pass transistor + divider + output cap with ESR + load. Prefer educational model with accessible loop; manufacturer macro-model can validate external behavior. Do not assume all LDOs need the same ESR range.

| WP | Task and required experiment | Budget |
|---|---|---|
| **CP05-WP01** | Identify amplifier, pass element and feedback sign; choose low-voltage target; verify DC output, line/load regulation and dropout entry. | 25–35 min |
| **CP05-WP02** | Small-signal error amplifier/pass/output network model; interpret load-dependent pole and possible ESR zero; MATLAB approximate loop plus LTspice loop gain where accessible. | 30–45 min |
| **CP05-WP03** | Sweep minimum/nominal/maximum load and 2–3 Cout/ESR combinations; measure droop/overshoot, recovery and phase margin *when directly measurable*. | 35–50 min |
| **CP05-WP04** | Choose output capacitor or compensation with explicit rationale; repeat nominal and worst-observed-condition verification; note macro-model/data-sheet limitations. | 30–50 min |

**PASS:** DC regulation and dropout explained; correct feedback sign; nominal voltage achieved; Cout/ESR and load effects compared; component selection supported by recorded behavior. **Transient response alone is not a phase-margin measurement**; do not claim PM unless loop measurement is valid.

**Transfer from CP-04:** loop gain and compensation methodology. **Later transfer:** 125 W buck Type II/III, load transient and PCB rail design. **Next:** separate 125 W Buck Converter project. See [RESULTS.md](RESULTS.md), [Study report](Documentation/Study_Report.qmd) and [Simulation index](SIMULATION_FILES.md). No repeat unless requested. Multiple Cout values, separate MATLAB run, precise recovery, 150 mA worst-case transient, manufacturer model and PVT/hardware validation are not claimed.
