# WORKFLOW — Lab execution and checkpoint protocol

## Mandatory sequence for every work package
1. **Where we are:** project ID, WP ID, progress and prerequisites from `STATE.md`.
2. **Physical meaning:** inputs/outputs/disturbances, units, expected effects, nonidealities.
3. **Mathematical basis:** only derivations needed for this WP, no gratuitous repetition.
4. **Software steps:** executable MATLAB, Simulink, Simscape, Robotics Toolbox or LTspice steps and how to inspect signals.
5. **Experiment:** vary at least one meaningful factor; log plots and metrics against expectations.
6. **Interpretation:** what did the model prove? limits of the model, not a claim about real hardware.
7. **Checkpoint:** PASS/PARTIAL/BLOCKED based on **observed** output; update `STATE.md` and append `SESSION_LOG.md`.

## Project completion
- One working primary model and as few scripts as necessary.
- Relevant plots and one compact comparison of real measured/simulated values.
- 3–5 competency questions, clearly distinguishing what was tested and what remains uncertain.
- PASS against `CP-xx/PLAN.md` conditions (no invented numerical performance).
- Carryover notes for next project.

## Time and scope
- WP times are working budgets, not guaranteed deadlines; extra 3–6 h globally for setup and debugging.
- After 20–30 min stuck, document cause and offer a reduced experiment rather than silently inflating scope.
- No standalone Onramp, redundant copy-paste projects, full custom CAD, or report for its own sake.
- MATLAB code, `.slx`, `.asc`, data, screenshots: commit only actual artifacts with useful names; avoid huge binary/generated files.

## Continuity
Use the repository as the source of truth. **Before each new session read `STATE.md`, `MASTER_PLAN.md` and active `PLAN.md`**; after each lesson update both checkpoint files. If a session happened locally but its data is not accessible, request the actual model/results rather than fabricating progress.

## Learner-led work and incremental checkpoints
- Read the checkpoint before assigning anything. Do not repeat completed tasks or require a restart just because another verification item remains open.
- After each submitted experiment, validated result, or partial lesson, save the actual user code and evidence and update STATE.md and SESSION_LOG.md immediately; do not wait for the entire WP to end or a reminder.
- Let the learner perform derivations and write code. Provide physical context, parameters, requirements, acceptance criteria and hints; provide complete solutions only on explicit request.
