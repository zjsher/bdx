---
name: build-loop
description: >-
  Use when asked to implement a settled phase or milestone of a Beads-tracked task.
  Builds it in one continuous context, with a tight executable check after each
  behavior and one independent boundary review.
---

# build-loop

Build one planned phase through a tight implementation loop. Keep the implementer
in context, prove each behavior as it lands, and record outcomes in Beads at the
phase boundary.

## Codex host execution (mandatory)

When the harness is Codex, run every shell tool call containing `bd` with
`sandbox_permissions: "require_escalated"`; for a direct `bd ...` command, also set
`prefix_rule: ["bd"]`. Treat a sandboxed Dolt connection failure as inconclusive and
retry at host level. Claude Code and other non-Codex harnesses must ignore this section
and use their normal execution path.

## Load the phase

The Bead is the whole record. Run `bd show <id>` (with comments) for the epic and
the phase's child issue. If no issue was named, use `bd ready` to find the next
phase child. Claim it with `bd update <child> --claim`. Read its description, design,
acceptance and notes, the repository instructions, nearby code patterns, and the
cheapest baseline command for the affected path. Run the baseline before editing.

Advance when the child issue is known, the baseline exits successfully, and its
acceptance names an observable behavior.

## Choose the assurance level

Use `build-loop` when one implementer can prove the phase with deterministic checks
and one independent boundary review. Use `bdx:slice-loop` instead when correctness
depends on state the phase gate cannot exercise reliably, a mistake would be hard to
detect or reverse before it affects others, consequential choices need independent
review while the code grows, or policy requires evidence for each increment.

## Lock the contract

Inspect the real seam, then emit:

```text
build-loop: <phase>
Behavior   <observable behavior that will exist>
Invariant  <boundary that remains true>
Seam       <existing interface or pattern being extended>
Proof      <command or scenario that demonstrates success>
```

Resolve product choices that can change the seam before implementation. Record a
material decision in the issue's notes (`bd update <id> --notes ...`) when future
work needs its rationale.

Advance when every field names actual behavior, an established code seam, or an
executable proof.

## Run the tight loop

For each coherent behavior that advances the contract:

1. Choose the smallest complete behavior. When the path has no runnable spine, start
   with the thinnest end-to-end path.
2. Read the files for that behavior and its closest established pattern.
3. Implement through the locked seam. Preserve the named invariant and established
   repository patterns.
4. Run the tightest deterministic check for the changed behavior. When that check
   does not exercise the runnable spine, run the spine heartbeat too.
5. Add a persisted regression check when existing coverage cannot observe the new
   behavior.
6. Repair from the failing evidence, rerun the check, and continue with the next
   settled behavior.

Use one deliberate red probe when the new seam or its proof has not yet
demonstrated that it can fail.

If two repair attempts produce the same result without new evidence, stop changing
code. Preserve the failing command and output, then report the exact missing decision,
access, or observable signal.

## Record outcomes in Beads

| Event | Durable action |
| --- | --- |
| Material tradeoff, divergence, or deferral | Update the issue's notes |
| Mid-flight finding | `bd comment <id> "..."` |
| Human decision or missing access | Comment with the exact question and current evidence |
| Context rotation or interruption | Comment naming the current frontier and next proof |

## Gate the phase

When the contract's behavior is working:

1. Run the broader relevant tests, typecheck, lint, build, or end-to-end scenario for
   the affected product area.
2. Run one fresh-context `bdx:quality-audit light` over the phase diff.
3. Repair each demonstrated blocking defect and rerun the affected proof and broad
   gate. Review the repair delta when it changes the audited mechanism.
4. Post one closing comment on the child issue with the observable result,
   verification commands, review verdict, and concrete deferred work, then
   `bd close <child> --reason "..."` unless the issue asks for human approval first.

The phase is complete when the broad gate exits successfully, the fresh review has no
unresolved blocking finding, and the acceptance criteria are true in the running
system.

## Report

```text
build-loop: <phase complete | handoff reason>

  Built    <observable behavior now working>
  Proof    <narrow checks and broad gate>
  Review   <fresh-review verdict>
  Beads    <comment posted, issue closed or awaiting approval>
  Next     <next ready child, or exact re-entry action>
```
