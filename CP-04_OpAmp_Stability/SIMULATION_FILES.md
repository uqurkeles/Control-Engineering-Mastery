# Simulation files

The original learner upload is retained in commit `4963cc6`. Eight ASC files are now organized by purpose. The upload included duplicate/misnamed files; the unloaded transient and loop injection and both compensation schematics were restored from the uploaded learner circuits and prior screenshots. ASCII 1u capacitor notation used for portability. Static source review only; restored files have not been rerun in LTspice.

| File | Analysis |
|---|---|
| [WP01_OpenLoop.asc](WP01_Modeling/LTspice/WP01_OpenLoop.asc) | Unloaded open-loop AC, V(out) |
| [WP01_VoltageFollower.asc](WP01_Modeling/LTspice/WP01_VoltageFollower.asc) | Unloaded closed-loop AC, V(out) |
| [WP01_VoltageFollower_Transient.asc](WP01_Modeling/LTspice/WP01_VoltageFollower_Transient.asc) | 100 mV near-step transient |
| [WP01 MATLAB](WP01_Modeling/wp01_opamp.m) | Learner MATLAB model (unchanged) |
| [WP02_LoopGain.asc](WP02_Loop_Gain/LTspice/WP02_LoopGain.asc) | Unloaded injection AC; -V(out)/V(fb) |
| [WP02_CapacitiveLoad.asc](WP02_Loop_Gain/LTspice/WP02_CapacitiveLoad.asc) | Loaded AC sweep |
| [WP02_CapacitiveLoad_Transient.asc](WP02_Loop_Gain/LTspice/WP02_CapacitiveLoad_Transient.asc) | Loaded transient sweep |
| [WP03_IsolationResistor.asc](WP03_Compensation/LTspice/WP03_IsolationResistor.asc) | Isolation resistor AC sweep, 10 nF |
| [WP03_IsolationResistor_Transient.asc](WP03_Compensation/LTspice/WP03_IsolationResistor_Transient.asc) | Isolation resistor transient, V(out) and V(load) |

For the already-completed heavy-load transient setup, replace `.param Cload=10n` with `.step param Cload list 10n 100n`, use `.step param Riso list 1m 47`, and stop at 50 us. This is a configuration of WP03, not a separate circuit. No rerun required for study progression. Prior screenshot evidence and analytic reference are in Documentation. WP04 starts with genuinely new manufacturer/dual-feedback work. Uploaded reference PDFs preserved, no raw outputs included in the upload.
