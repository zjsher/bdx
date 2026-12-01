---
name: reconcile
description: >-
  Use when the open bd queue has drifted from what is actually built. Checks open
  issues and open phase children against code evidence, comments, and notes;
  closes demonstrably finished children with a closing comment and flags drift.
  Use triage for incoming work instead.
---

## Codex host execution (mandatory)

When the harness is Codex, invoke every shell tool call that runs `bd` with `sandbox_permissions: "require_escalated"`; for a direct `bd ...` command, also set `prefix_rule: ["bd"]`. The installed allow rule only pre-approves escalation—it does not move a default call outside the workspace sandbox. This applies to read-only commands too. If a sandboxed call reports a Dolt connection failure, retry at host level before diagnosing Dolt as down; wrappers inherit the sandbox. Claude Code and other non-Codex harnesses must ignore this section and use their normal execution path.

The queue rots in one direction: work ships, the session ends, nobody closes the issue, and `bd ready` stops being true. This skill re-grounds the queue against the two things that can't lie: the code on disk and git history. Comments and notes are leads; a probe is the proof.

It works at two granularities with the same evidence bar:

- **Child-level**: is this phase child's acceptance already met?
- **Issue-level**: is this standalone issue or epic done, or superseded by another issue?

**Trigger**: `bd ready` or the open queue no longer matches reality. **Skip** when you already know one issue is done (close it directly with a closing comment), or when sorting incoming work (`bdx:triage`).

## Arguments

| `$ARGUMENTS` | Mode |
|---|---|
| (empty) | every open and in-progress issue in this repository |
| `<id>` | one issue, plus its open children if it is an epic; deep pass |
| `--children` | children-only sweep: probe open phase children, propose no epic or standalone closes. Ignores `--stale`. Cheap and safe to run weekly. |
| `--stale <duration>` | limit issue-level work to issues not updated within the duration (default `30d`; `--stale 0` disables) |
| `--apply` | after the report, execute approved actions, still behind a confirmation |
| `-C <repo>` | reconcile another repository's Beads database (`bd -C <repo> ...`) and probe that repository's code |

## Evidence tiers

A **claim** is one issue or one child. Only **SHIPPED** and **SUPERSEDED** may be acted on.

| Tier | Requires | Action |
|---|---|---|
| **SHIPPED** | A probe you ran came back positive: the named file, symbol, route, or test exists; `git log --grep=<id>` or `git log -S<symbol>` shows the commit; or the issue's acceptance command passes. Quote the one-line result. | propose close |
| **SUPERSEDED** | Another issue (open or closed) describes this exact work, and one code probe corroborates it. | propose `bd supersede` |
| **PARTIAL** | An epic with some children SHIPPED and others not, or a standalone issue with part of its acceptance met. | stays open; record what is proven |
| **PLAUSIBLE** | Overlap in prose only: a comment or another issue "sounds like" this, but no probe confirms it. | Ask list |
| **OPEN** | Probes ran and found nothing. | leave alone |
| **UNVERIFIABLE** | The repo is not on disk, or the acceptance is not code (a decision, docs review, ops step, "discuss with X"). | Ask list, with the reason |

**Absence of evidence is not completion.** A wrongly reopened issue costs a minute; a wrongly closed one loses the work.

## Process

1. **Build the worklist.** `bd list -s open,in_progress --json`, apply `--stale`, and report how many issues were filtered out. For each epic, add its open children (`bd list --parent <epic> -s open,in_progress --json`).
2. **Cheap pass, no repo reads.** `bd show <id>` for each claim (description, design, acceptance, notes, comments, deps). Note leads: a comment saying "shipped in PR-123", notes recording a decision that ended the work, a closed issue that duplicates this one, or a child whose blockers are all closed but which is not marked done.
3. **Derive probes.** Turn each claim's acceptance into one to three runnable, read-only checks that name a thing: `rg -n "terminateDeadlineMs" libs/`, `test -f apps/ui/src/ExportDialog.vue`, `git log --oneline --grep=<id>`, `git log -S"<symbol>" --oneline`. Acceptance that yields no nameable probe is UNVERIFIABLE; do not invent a probe to force a verdict.
4. **Run probes read-only.** Never checkout, stash, pull, install, or build in the target repo. Running an existing cheap test command named in acceptance is fine. If the tree is dirty or on an unexpected branch, say so in the report.
5. **Classify** each claim with its quoted evidence. An epic is closeable only when every child is closed (or SHIPPED in this run) and its own acceptance probes are SHIPPED; closed children are corroboration, not a substitute, because the last mile (docs, migration, rollout) often lives only on the epic.
6. **Report** (below). Nothing has been mutated yet. Stop here unless `--apply` or the user picks from the report.
7. **Confirm, then apply, children first.** Confirm child closes and issue-level closes as two separate batches. For each approved close:

   ```bash
   bd comment <id> "reconcile: closed from code evidence — <probe> → <result>"
   bd close <id> --reason "<what shipped, one line>"
   ```

   For an approved supersede: `bd supersede <id> --with <target>`. For a PARTIAL epic, add one rollup comment naming the children closed and what remains. Report each action in one line.

Above roughly eight issues, group claims by area and dispatch one read-only investigator subagent per group, handing it each claim's id, acceptance text, and leads verbatim. Investigators return per claim: tier, probes run verbatim, quoted result, a one-line rationale, and a divergence note when the code meets acceptance differently than written. They never run `bd` writes; all mutation stays in the parent session.

## Report

```
Reconciled 23 issues (of 50 open; 27 filtered by --stale 30d), 31 open children probed.

CLOSE: children (6 across 3 epics)
  bd-r3un.2  "Phase 2: batch chunking"            rg -n "chunkBy(" libs/five9/import.ts → L88
  bd-r3un.3  "Phase 3: import status endpoint"    git log -S"importsStatusHandler" → 4f1a09b
             diverged: landed as /api/v2/imports/status

CLOSE: issues (2)
  bd-9kl6    "worker terminate deadline"           git log -S"terminateDeadlineMs" → a91f2c3

SUPERSEDE (1)
  bd-p3ux    → bd-77x   bd-77x acceptance covers filter casing; rg confirms

PARTIAL (1)
  bd-r3un    2 of 4 children proven; open: retry policy, docs

ASK (2)
  bd-w2cq    "revisit queue backpressure"          PLAUSIBLE     bd-1z7q covers a different queue
  bd-mml1    "write up licensing decision"         UNVERIFIABLE  not code

DRIFT (1)
  bd-k2aa    design says reuse JobQueue; code added a second queue in libs/sched/

STILL OPEN (9)
  bd-ijpa, bd-j1y3, ...
```

Every verdict carries its quoted evidence line. Under `--children`, print only the child closes, Ask, Drift, and counts.

## Rules

- **No prose-only closes.** A comment or note describing the work is a lead; the probe is the proof. PLAUSIBLE always goes to Ask.
- **Every close gets a closing comment** with the evidence before `bd close`, so `bd show` alone explains why it closed.
- **Flag drift, don't fix it.** When code contradicts an issue's design or acceptance, or a reverted change suggests a closed issue should reopen, report it under DRIFT. Do not edit design, acceptance, or reopen issues; the user decides.
- **Don't refile.** Follow-ups found mid-reconcile are reported, not created.
- **Read-only in every target repo.**
- **One round.** Unresolved items stay open for the next run.
- **State the filter.** Always print how many issues `--stale` excluded.
- **A missing repo is UNVERIFIABLE, not OPEN.**
