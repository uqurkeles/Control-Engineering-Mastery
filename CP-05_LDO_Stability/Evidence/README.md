# CP05 — WP01 evidence catalogue

Original user-provided LTspice screenshots. Images are preserved without cropping, recoloring or editing. Local ASC has not been uploaded as of this checkpoint.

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
