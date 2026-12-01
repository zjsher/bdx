---
name: triage
description: >-
  Use when quick-captured or unplanned bd issues have piled up and need sorting.
  Merges each into existing work or turns it into a planned issue using the
  bdx:plan conventions. Triage structures work for later and never starts execution.
---

## Codex host execution (mandatory)

When the harness is Codex, invoke every shell tool call that runs `bd` with `sandbox_permissions: "require_escalated"`; for a direct `bd ...` command, also set `prefix_rule: ["bd"]`. The installed allow rule only pre-approves escalation—it does not move a default call outside the workspace sandbox. This applies to read-only commands too. If a sandboxed call reports a Dolt connection failure, retry at host level before diagnosing Dolt as down; wrappers inherit the sandbox. Claude Code and other non-Codex harnesses must ignore this section and use their normal execution path.

Turn quick captures (`bd create "<title>"` with little else) into issues someone can pick up cold. For each item: merge it into an existing issue when it is clearly the same workstream, or plan it in place. The output is a set of issues ready for `bd ready`; triage never claims or starts them.

**Trigger**: the unplanned queue needs draining. **Skip** for a single item you already understand—run `bdx:plan <id>` directly.

## Worklist

| `$ARGUMENTS` | Worklist |
|---|---|
| (empty) | every open, top-level, unplanned issue |
| `<id>` | that one issue |

An issue is **unplanned** when it is open or in progress, has no parent, and is missing a description, design, or acceptance. Build the list with `bd list -s open,in_progress --no-parent --json` and keep entries whose description, design, or acceptance field is absent or empty (empty fields are omitted from the JSON) (`bd list --empty-description` is a quick first cut). Skip epics that already have children. Process oldest first. For another repository, prefix commands with `bd -C <repo>`.

## Per item

1. **Read it.** `bd show <id>`, including comments. Extract the intent in one or two sentences and a few search keywords.
2. **Search for matches.** `bd search "<keywords>"` and `bd list -s open,in_progress,blocked`. Consider the top five candidates, excluding the item itself.
3. **Classify.**
   - **Merge (clear)**: same bug, obvious continuation, or a step of an existing epic.
   - **Plan (clear)**: no relevant candidate; a new piece of work.
   - **Ambiguous**: a plausible match you are not sure of. Defer it; do not guess.
4. **Act on clear items.**
   - Merge into an issue: `bd comment <target> "merged from <id>: <title> — <body>"`, then `bd supersede <id> --with <target>`. If the capture changes the target's scope, say so in the same comment so the target's design and acceptance get revisited.
   - Merge as a new phase of an epic: `bd update <id> --parent <epic>`, fill its fields per `bdx:plan`, and add `bd dep add` if it must follow an existing child.
   - Plan: fill the issue in place following `bdx:plan` (description, design, acceptance, notes; children per phase when multi-step). Keep the original capture text in the description. Where the capture lacks the information for a real design or acceptance, write what is known and put the gaps in notes as open questions rather than inventing detail.
5. **Record** one line per item for the report. A failure on one item does not stop the batch.

## Ambiguous items

After the silent pass, present ambiguous items as one batch:

```
2 items need a decision:

1. bd-abc "dashboard layout broken" — possibly part of bd-77x (dashboard refactor)
   [m]erge into bd-77x / [p]lan as its own issue / [s]kip
2. ...
```

Apply the answers. Skipped items stay as they are and come up on the next run.

## Report

```
Triaged 6 issues — 3 planned, 2 merged, 1 skipped.
  planned  bd-ghi  "fix login regression"     (2 phases: bd-ghi.1, bd-ghi.2)
  planned  bd-jkl  "add export button"        open questions: export format
  merged   bd-mno  → bd-77x  (dashboard refactor)
  skipped  bd-pqr  needs more context
```

## Rules

- **Never start execution.** No `--claim`, no status changes beyond what supersede does, no code edits.
- **Err toward planning over merging.** A capture merged into the wrong issue is lost; a slight duplicate is cheap. When unsure, it is ambiguous.
- **Silent pass first, then ask once.** The user wants to see what was done, not answer N prompts.
- **Don't modify an item until its decision is made.** No partial field edits during classification.
- **Don't rewrite a target's fields when merging.** The merge goes in a comment; revising the target's design or acceptance is a separate `bdx:plan` pass with the user.
