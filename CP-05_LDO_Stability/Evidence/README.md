# CP05 — WP01 evidence catalogue

Original user-provided LTspice screenshots. Images are preserved without cropping, recoloring or editing. Source ASC files were subsequently uploaded in commit 073921c. See [simulation index](../SIMULATION_FILES.md).

| File | Source filename | Content |
|---|---|---|
| WP01_01_Circuit.webp | image(20261231-224501).webp | 5 V PMOS LDO topology, feedback divider and B source expression |
| WP01_01_MOSFET_Attributes.webp | image(20261231-224550).webp | LTspice component attribute editor: W=1u L=1u |
| WP01_01_OperatingPoint.webp | image(20261231-224650).webp | Actual .op numeric evidence |
| WP01_02_LineSweep.webp | image(20261231-225317).webp | Actual .dc V1 2.5 5.5 0.01, three traces (Vout, Vgate, VSG) |

## WP01.1 — nominal DC

5 V input, 3.3 V target, 1.2 V reference, R1=17.5 kΩ, R2=10 kΩ, RL=33 Ω, Cout=10 µF. Level-1 PMOS (VTO=-1 V, KP=0.25 A/V², LAMBDA=0.02 1/V, W=L=1 µm). B source Vgate=limit(Vin+1000*(Vfb−Vref),0,Vin). Vout=3.29483 V, Vfb=1.19812 V, Vgate=3.12061 V, I(R3)=99.8434 mA, I(R1)=119.812 µA, source current=99.9635 mA. Error −0.157%, within ±1%. Calculated VSG=1.87939 V, VSD=1.70517 V, VOV=0.87939 V, saturation region. Calculated current 99.9625 mA. 

## WP01.2 — input sweep (partial)

Three-panel plot, VIN 2.5–5.5 V in 10 mV steps:
- Vout increases with VIN in dropout then levels near 3.3 V.
- Vgate is clamped to 0 V in dropout, then rises from the visible knee near VIN≈3.46 V. The amplifier cannot drive the PMOS harder once its lower gate rail is reached.
- VSG follows VIN while Vgate=0 V, reaches a maximum near the knee, then decreases toward ~1.88 V in saturation. The pass device operating region changes as VIN changes, so VSG need not stay constant until the pass element has sufficient VSD.
- RL is fixed at 33 Ω, not a constant-current sink. Iload therefore decreases during dropout. No cursor or .meas numerical result supplied for the sweep.
- Teaching threshold: Vout=0.99×3.3=3.267 V. Independent analytical prediction with level-1 triode equation, gate clamped at 0 and feedback divider included: VIN≈3.43507 V, VIN−Vout≈168.07 mV. Separate analytical gate-unclamp boundary VIN≈3.45811 V. These are model predictions, not extracted LTspice values.
- Next: measure VIN at threshold and Vout at VIN=4 V and 5.5 V for line regulation, then load sweep.

No independent simulator run. Final report to be compiled after the project.

## WP01.3 — combined DC line/load sweep (PASS)

Original snapshots `WP01_03_LoadSweep_Circuit.png` (image(7).png) and `WP01_03_LoadSweep.webp` (image(20261231-230019).webp). The plot shows four VIN sweeps at RL=330, 66, 33, 22 Ω, nominally 10, 50, 100, 150 mA. Colors correspond to step order (green, blue, red, cyan). Higher load moves the onset of regulation to the right because increasing pass current requires more headroom. At high VIN curves remain near 3.3 V but separate slightly due to finite loop gain. The load is resistive, not constant current. Actual numeric log: [WP01_03_Measurements.txt](WP01_03_Measurements.txt).

| RL (Ω) | VIN at VOUT=3.267 V (V) | Dropout (mV) | VOUT @4V (V) | @5V (V) | @5.5V (V) | Line (µV/V, 4→5.5V) |
|---:|---:|---:|---:|---:|---:|---:|
|330|3.284603|17.603|3.29647350311|3.29648089409|3.29648470879|7.470|
|66|3.352777|85.777|3.29552197456|3.29553866386|3.29554700851|16.689|
|33|3.435074|168.074|3.29474282265|3.29483175278|3.29484319687|66.916|
|22|3.514435|247.435|3.29397702217|3.29428911209|3.29430317879|217.438|

All VOUT at VIN 4/5/5.5 V within ±1% of 3.3 V. At nominal 33 Ω, analytical threshold VIN=3.43507348 V agrees with measured 3.43507375 V. At VIN=5 V, load regulation across 330→22 Ω: ΔVOUT=-2.191782 mV, actual current difference ≈139.74 mA, effective output resistance ≈15.683 mΩ (magnitude). From nominal OP, PIN=0.499816 W, useful PLOAD=0.328967 W, difference 0.170849 W, efficiency 65.818%. Calculation uses ideal model, no real quiescent-current or thermal model. LTspice warned that W=L=1 µm is shorter/narrower than recommended for LEVEL=1. This is a pedagogical square-law model rather than calibrated device geometry; no physical validation. WP01 complete. Subsequent WP02–WP04 results are recorded in the [study report](../Documentation/Study_Report.qmd) and [measurement data](../Documentation/Data/README.md).
