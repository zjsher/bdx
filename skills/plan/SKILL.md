---
name: plan
description: >-
  Use when non-trivial work needs a written plan before execution or handoff, or
  when an existing bare bd issue needs its fields filled in. Writes the goal,
  design, acceptance, and notes into one Beads issue and, for multi-step work,
  an epic with one ordered child issue per phase.
---

## Codex host execution (mandatory)

When the harness is Codex, invoke every shell tool call that runs `bd` with `sandbox_permissions: "require_escalated"`; for a direct `bd ...` command, also set `prefix_rule: ["bd"]`. The installed allow rule only pre-approves escalation—it does not move a default call outside the workspace sandbox. This applies to read-only commands too. If a sandboxed call reports a Dolt connection failure, retry at host level before diagnosing Dolt as down; wrappers inherit the sandbox. Claude Code and other non-Codex harnesses must ignore this section and use their normal execution path.

The Beads issue is the whole plan. Write it so an agent can pick it up cold with `bd show <id>` and execute—no "see our chat" references.

**Trigger**: non-trivial work that should be planned before it is built, or an existing issue (`$ARGUMENTS` is a bd id) that has a title but no real description, design, or acceptance. **Skip** when a one-line `bd create "<title>"` is already the whole record.

## Field contract

| Field | Holds |
|---|---|
| description | Goal and context: what we are building, why, constraints, related tickets and issues. |
| design | Approach: existing behavior and mechanisms reused, the seam being deepened, any genuinely new mechanism and why reuse was rejected, behavior intentionally left unchanged. |
| acceptance | How we know it is done: tests, commands, observable behavior. |
| notes | Decisions already made (with who decided) and open questions. Kept current as work proceeds. |

Children get the same fields, scoped to their phase. Closing a child records that its acceptance passed; there is no separate progress list.

## Think before writing

1. **Trace existing seams first.** Before proposing an approach, read the code end to end for the behavior in question: modules, persistence, protocols, lifecycle owners, recovery paths, and tests that overlap the request. Prefer deepening the module that already owns the data or lifecycle. Introduce a new module, schema field, storage artifact, protocol, queue, or state machine only when a concrete invariant cannot be met at an existing seam, and record that evidence in design. Each durable artifact and lifecycle needs one clear owner; do not duplicate persistence, retry, recovery, authorization, or presentation logic.
2. **Find the smallest behavioral gap.** State it in one or two sentences. If you cannot, the request is not understood yet.
3. **Clarify before committing.** Ask the user about anything that would change the design or acceptance: ambiguous scope, conflicting constraints, unstated non-goals, policy choices. Ask one focused round of questions; do not guess on consequential decisions. Unresolved items go in notes as open questions with the options being weighed.
4. **Size the phases.** One phase is one coherent, independently verifiable change that a single build session can finish—typically one behavior plus its tests. Split a phase that has two unrelated acceptance checks; merge phases that cannot be verified apart. Order them so the earliest phase proves the riskiest assumption or lays the seam others depend on. Single-phase work needs no epic.

## Create

**New work, single phase**

```bash
bd create "<title>" -t task -p <0-3> --silent \
  -d "<goal and context>" --design "<approach>" \
  --acceptance "<done criteria>" --notes "<decisions; open questions>"
```

**New work, multiple phases**

```bash
EPIC=$(bd create "<title>" -t epic -p <0-3> --silent -d ... --design ... --acceptance ... --notes ...)
P1=$(bd create "Phase 1: <name>" -t task --parent="$EPIC" --silent -d ... --design ... --acceptance ...)
P2=$(bd create "Phase 2: <name>" -t task --parent="$EPIC" --silent -d ... --design ... --acceptance ...)
bd dep add "$P2" "$P1"     # later phase depends on earlier
```

Add deps only where order is real; phases that can run independently stay unlinked so `bd ready --parent="$EPIC"` shows them together. The epic's acceptance covers the whole outcome, including any last mile (docs, migration, rollout) that no single phase owns.

**Existing issue** (`$ARGUMENTS` is a bd id): `bd show <id>` first and keep its original intent—fold the existing description into the new one rather than discarding it. Fill missing fields with `bd update <id> -d ... --design ... --acceptance ... --notes ...`. If it needs phases, convert it with `bd update <id> -t epic` and create children with `--parent=<id>`. If design or acceptance already exist, revise them in place only with the user's agreement; otherwise add a `bd comment` proposing the change.

Use `--body-file`/`--design-file` with a temp file under `/tmp` for long text instead of fighting shell quoting. Add `-l <label>` only when the project already uses that label for a query someone runs. For a different repository, prefix every command with `bd -C <repo>`.

If the work rolls up under an existing epic, pass `--parent=<epic>` on the new issue rather than creating a second epic.

## Priority

`-p 0` urgent or blocking; `-p 1` this week; `-p 2` normal backlog (default when the user gave no signal); `-p 3` someday.

## Rules

- **Acceptance is verifiable.** "Refactor auth" is not acceptance. "`requireAuth` lives in `src/auth/middleware.ts` and `make test` passes" is.
- **Settled vs pending.** Notes separate decisions already made from open questions, so the builder knows what not to reopen.
- **Don't bloat.** Omit what you don't know instead of writing "TBD". A plan is a handoff, not a design doc.
- **One record per fact.** Narrative lives in the issue fields; mid-flight findings go to `bd comment`; durable project knowledge goes to `bd remember`. Do not write plan Markdown files.
- **Reshape, don't rewrite history.** If the work's shape fundamentally changes, supersede the old issue (`bd supersede <old> --with <new>`) and plan a new one.
- **Plan only.** This skill does not claim or start work. Execution starts with `bd show <id>` and `bd update <id> --claim`, then `bdx:build-loop`, `bdx:slice`, or `bdx:slice-loop` on the next ready child.

## Report

One line: the issue id (and child ids in order), priority, parent if any, and the first ready child.
