## v0.16.2 (2026-12-01)

Only two commit messages were provided, with no code diffs, so the entry below is limited to what the messages say.

## v0.16.2

### 🐛 Bug Fixes
- [commits] Fixed escaping of the inserted agent home context (commit 016d52e). The message doesn't say which functions or files changed.

### 🛠️ Improvements
- [commits] Version bump to v0.16.2 (commit 6efc558).

No features are listed because none are visible in the commits. Because there are no diffs, I can't name specific functions, components, or the exact escaping behavior that changed.

## v0.16.1 (2026-09-30)

### 🐛 Bug Fixes
- [commits] Fixed escaping of the inserted agent home context (commit 016d52e)

**Note:** Only a single commit message was provided and no code diffs were included. I can't name the affected functions, components, or the exact escaping behavior without making things up. If you share the diff for `016d52e`, I can make this entry more specific.

## v0.16.0 (2026-09-06)

### ⚠️ Insufficient Information

- No code diffs were provided, and the commit messages ("optin", ".") do not contain enough detail to determine specific functionality, files changed, or implementation details.
- Unable to generate a meaningful changelog without access to the actual code changes.

**Recommendation:** Please provide the diff content for commits `ab1bd79` and `1ad7960` so an accurate changelog can be written based on the actual code modifications.

## v0.15.1 (2026-08-31)

### ✨ Features
- [commits] Added agent YAML orchestration functionality (dfb1ce4)

---

**Note:** No code diffs were provided in the input—only commit hashes and messages ("agent yamlorchestration" and "..."). The second commit message is empty/placeholder, so no details could be extracted. To generate a more accurate and detailed changelog, please provide the actual code diffs showing what was added, changed, or fixed in these commits.

## v0.14.1 (2026-08-24)

### 🛠️ Improvements
- [commits] Reverted implementation to restore the Markdown (MD) based approach, replacing a previously used alternative method
- [commits] Bumped version number for release

*Note: No code diffs were provided alongside these commits, so specific implementation details could not be verified.*

## v0.15.0 (2026-08-24)

### Restored lifecycle

- Restored the complete pre-0.14 Markdown-backed workflow: `plan`, `attach`,
  `check`, `dump`, `summarize`, and `close` again persist durable narrative under
  `$AGENT_HOME` while Beads retains task identity, status, and dependencies.
- Restored the supporting lifecycle hooks, helper scripts, manifest/persona tools,
  implementation skills, examples, installer behavior, and focused tests from
  v0.13.0.
- Kept external tracker synchronization provider-neutral by continuing to use
  native Beads integrations; bdx does not add a second Linear/Jira sync layer.

## v0.13.0 (2026-08-23)

### ✨ Features
- [commits] Added safe Linear projection discovery for locating Linear workspace/project mappings
- [commits] Added bounded Linear issue transport to move issues between systems with limits/safeguards
- [commits] Added inbound Linear reconciliation to sync changes from Linear back into the local system
- [commits] Installed native Beads agent integration for direct Beads connectivity

### 🛠️ Improvements
- [commits] **Breaking:** Refactored `bdx` to be Beads-native, changing its core architecture/behavior

## v0.14.0 (2026-08-23)

### Breaking change

- Recast bdx as a two-skill, Beads-native workflow pack: `build-loop` and
  `quality-audit`.
- Removed the parallel Markdown plan/context/summary lifecycle, `$AGENT_HOME`,
  lifecycle hooks, helper scripts, and artifact examples.
- Removed all provider-specific synchronization and projection code. Native Beads
  now owns every external integration without bdx policy or state layered on top.
- Reworked `build-loop` to compose with the official Beads skill and `bd prime`
  instead of duplicating native lifecycle commands or field guidance.

## v0.12.0 (2026-08-07)

I'm unable to generate meaningful release notes from the information provided. Here's why:

**Issue:** The only commit message is "ntoe" (appears to be a typo, possibly for "note"), and no code diffs were included in the input for analysis.

**What I need to write accurate release notes:**
1. The actual code diffs showing what files/functions were changed
2. Or a more descriptive commit message explaining the change

Without this information, I cannot responsibly describe features, fixes, or improvements — doing so would mean fabricating content, which violates the core instruction to describe only what's actually in the code.

**Suggestion:** Please provide the `git diff` or `git show` output for commit `e6833df`, and I'll write a precise, accurate changelog entry based on the real changes.

## v0.11.0 (2026-08-07)

I don't have enough information to write a specific changelog. The commit message "reconcile" gives no detail about what was changed, and no code diffs were actually provided in the prompt (only the placeholder text "CODE DIFFS below" without actual diff content).

To write an accurate, non-fabricated changelog, I would need:

1. The actual code diff content showing files changed, lines added/removed
2. Or at minimum, more context about what "reconcile" refers to (e.g., reconciling state, data, branches, configs, etc.)

**Please provide:**
- The actual diff output (`git show 09f711d` or `git diff`)
- Or a list of files changed with their modifications

Once you share the actual code changes, I can accurately identify:
- What functions/components were added or modified
- Whether this fixes a bug, adds a feature, or improves existing code
- Specific technical details to include in the changelog

I won't guess or invent functionality that I can't verify from actual code.

## v0.10.3 (2026-08-06)

### ✨ Features
- [commits] Added a lightweight build loop for the agent coding workflow

### 🛠️ Improvements
- [commits] Iterated on the build-loop implementation with follow-up refinements
- [commits] Added research documentation on lightweight agent coding loops to inform design decisions

## v0.10.2 (2026-08-01)

### 🛠️ Improvements
- [commits] Added structural build (bd) configuration for codex running on host machine

**Note:** No code diffs were provided with this commit—only the commit message "codex structural bd on host machine" was available for analysis. A more detailed changelog would require access to the actual file changes to accurately describe functions, components, or capabilities affected.

## v0.10.1 (2026-08-01)

### 📦 Release Notes — v0.10.1

- [commits] No code diffs were provided with these commits, and the commit messages ("release v0.10.1", ".") do not contain descriptive information about specific changes.

**Note:** Unable to generate detailed changelog entries without access to the actual code diffs. The commit messages alone do not indicate what features, fixes, or improvements were included in this release. Please provide the code diffs for v0.10.1 to generate an accurate, detailed changelog.

## v0.10.0 (2026-08-01)

It looks like there isn't enough information to generate a changelog. The commit message is empty (".") and no code diffs were provided in your message.

To write an accurate changelog, I need at least one of the following:
- The actual code diffs showing what lines were added/removed/changed
- File names that were modified
- A meaningful commit message describing the change

Could you please share the diff content or additional details about what changed in this commit?

## v0.9.0 (2026-08-01)

### ✨ Features
- [commits] Added support for Codex

**Note:** No code diffs were provided in the input, only the commit message "codex support." A more detailed changelog would require the actual code changes to identify specific functions, components, or capabilities that were implemented.

## v0.8.6 (2026-07-31)

### ✨ Features
- [commits] Added support for Codex based on commit message "codex support"

**Note:** No code diffs were provided for this commit, only the commit message. A more detailed changelog would require access to the actual code changes to accurately describe the specific functionality, components, or files affected by this Codex support addition.

## v0.8.5 (2026-07-30)

### 🛠️ Improvements
- [commits] Updated quality audit logic to include a materiality bar for filtering or prioritizing findings
- [commits] Added credits to the quality audit output/feature

*Note: No code diffs were provided, so this changelog is based solely on the commit message. Limited detail is available on the specific implementation.*

## v0.8.3 (2026-07-27)

### 🛠️ Improvements
- [commits] Two updates labeled "anti-treadmill" were made, though no code diffs were provided to detail the specific changes

### 📦 Release
- [commits] Version v0.8.3 released

**Note:** No code diffs were included for the "anti-treadmill" commits, so the specific functionality or fixes cannot be detailed beyond the commit messages provided.

## v0.8.3 (2026-07-27)

### 🛠️ Improvements
- [commits] Added a change referred to as "anti-treadmill" (commit 78c4e1c) — no code diff was provided, so the specific implementation details cannot be confirmed
- [commits] Version bumped to v0.8.3 as part of the release commit (6688456)

**Note:** Only commit messages were provided for this changelog, without accompanying code diffs. The description above reflects the limited information available (commit titles only) and should be verified against the actual code changes for accuracy.

## v0.8.3 (2026-07-27)

### 🛠️ Improvements
- [commits] Set quality-audit to use "medium" mode instead of previous default

### 📦 Release
- [commits] Bumped release version to v0.8.3
- [commits] Bumped release version to v0.8.2

## v0.8.2 (2026-07-27)

### 🛠️ Improvements
- [commits] Set quality-audit process to use "medium" mode

### 📦 Release
- [commits] Released version v0.8.2

## v0.8.2 (2026-07-26)

## v0.8.2

Insufficient information available to generate a detailed changelog. The commit history provided only includes a version bump (`a9ca494 release v0.8.2`) and an unlabeled commit (`35e4e42 ...`) with no accompanying code diffs or descriptive messages.

### 📝 Notes
- [commits] Version bumped to v0.8.2, but no code diffs or descriptive commit messages were provided to determine specific changes.

*Please provide the code diffs or more detailed commit messages for a complete changelog.*

## v0.8.1 (2026-07-26)

### ⚠️ Insufficient Information

- No commit message, diff content, or code changes were provided for commit `35e4e42` — unable to determine what was actually changed, added, or fixed.

Please provide the commit message and/or code diff so an accurate changelog can be generated.

## v0.8.0 (2026-07-17)

### 📦 Release
- [commits] Version bump to v0.8.0

**Note:** No code diffs were provided for these commits, and the commit messages ("release v0.8.0" and "Care") do not contain enough detail to determine specific features, bug fixes, or improvements. Please provide the actual code diffs for a more detailed and accurate changelog.

## v0.7.5 (2026-07-17)

I'm unable to generate a meaningful changelog from the information provided. The commit message "Care" (6c67391) gives no substantive detail, and no actual code diffs were included in the input for me to analyze.

To write an accurate changelog following the rules (especially Rule #1: no fabrication), I would need:

1. **The actual code diff/patch content** showing what files were changed, added, or removed
2. Function names, class names, or component names that were modified
3. Specific logic changes (e.g., new conditionals, new API endpoints, altered return values)

**What I can confirm from the commit message alone:**
- A single commit titled "Care" was made (hash: 6c67391)
- No description of scope, files affected, or intent is discernible from this title

If you provide the actual diff output (e.g., `git show 6c67391` or `git diff`), I can produce a proper changelog with specific, source-attributed entries like:

```
### ✨ Features
- [code] Added validation for `patientCareLevel` in `CareService.ts`
```

Please share the diff content and I'll generate accurate release notes based on the real changes.

## v0.7.4 (2026-07-17)

### 🛠️ Improvements
- [commits] Improved skeleton and slice handling based on commit message "Skeleton / slice improvements"

Note: No code diffs were provided, only the commit message. A more detailed and accurate changelog would require access to the actual code changes to identify specific functions, components, or behaviors affected.

## v0.7.3 (2026-07-17)

### 🛠️ Improvements
- [commits] Continued work on an application "skeleton" (initial structural/scaffolding work)
- [commits] Tuning adjustments made to "slice" logic as part of the skeleton work

**Note:** Only commit messages were provided ("Skeleton and slice tuning", "Skeleton work") with no accompanying code diffs, so specific implementation details (function names, components, files changed) cannot be determined or described.

## v0.7.2 (2026-07-17)

### 📝 Notes
- [commits] No code diffs were provided—only a commit message ("Skeleton work") is available, which is insufficient to determine specific features, fixes, or improvements.

If you can share the actual code diffs associated with this commit, I can provide a detailed, accurate changelog based on the real changes made.

## v0.7.1 (2026-07-17)

### ✨ Features
- [commits] Added a "fast mode" for Skeleton (based on commit message; no code diff provided to detail implementation)

**Note:** Only a commit message ("Skeleton - fast mode") was provided with no accompanying code diff. Unable to verify specific functions, components, or implementation details without the actual code changes. Please provide the diff for a more accurate and detailed changelog.

## v0.7.0 (2026-07-17)

### ⚠️ Insufficient Information

- [commits] The only commit available is "91486b3 Skeleton" with no accompanying code diff, making it impossible to determine specific features, fixes, or improvements introduced.

**Note:** To generate an accurate changelog, please provide the actual code diffs associated with this commit. Based solely on the commit message "Skeleton," it's likely this represents initial project scaffolding or boilerplate setup, but no concrete functionality can be confirmed without seeing the actual changes.

## v0.6.3 (2026-07-17)

### 🛠️ Improvements
- [commits] Added a "fast mode" option, per commit message "Fast mode, simplifications"
- [commits] Simplified existing code/logic as indicated by the commit message

**Note:** No code diffs were provided—only the commit message "Fast mode, simplifications" was available. This changelog is limited to what can be inferred from that message alone. For a more detailed and accurate changelog, please provide the actual code diffs.

## v0.6.1 (2026-07-16)

### 🛠️ Improvements
- [commits] Two quality-of-life improvements were made (1dc3bb7, beee820), though no code diffs were provided to detail the specific changes.

*Note: No code diffs were included in the provided information, so specific implementation details (function names, components, or exact behavior changes) cannot be determined. Only commit messages labeled "QoL" were available.*

## v0.6.1 (2026-07-16)

### 🛠️ Improvements
- [commits] General quality-of-life improvements (no code diff provided to specify exact changes)

**Note:** Only the commit message "QoL" was provided with no accompanying code diffs, so specific implementation details (function names, components, or behavioral changes) cannot be determined. Please provide the code diff for a more detailed and accurate changelog entry.

## v0.6.0 (2026-07-16)

### ✨ Features
- [commits] Added a new "quality-audit" skill

### 🛠️ Improvements
- [commits] Renamed repository to `bdx`
- [commits] Documented `slice`, `slice-review`, and `slice-loop` commands in the README

## v0.5.18 (2026-07-16)

### ✨ Features
- [commits] Added a new "Slice" feature along with an associated slice review capability

### 🐛 Bug Fixes
- [commits] Addressed a failure mode related to the `jq` dependency

### 🛠️ Improvements
- [commits] Iterated on the Slice feature with a slice-loop mechanism and additional slice-review refinements

## v0.5.17 (2026-07-16)

### 🛠️ Improvements
- [commits] General improvements made to the codebase (commit c872d48: "Improvements")

**Note:** No code diffs were provided in the input, only the commit message "Improvements." Without access to the actual code changes, specific details about functions, components, or capabilities modified cannot be determined. Please provide the diff content for a more detailed and accurate changelog.

## v0.5.16 (2026-07-16)

### 🛠️ Improvements
- [commits] Updated persona configuration ("Persona update") — no code diffs were provided, so specific changes cannot be detailed further.

**Note:** No code diffs were included with this commit, only the message "Persona update." Without visible diffs, I cannot verify or describe specific functional changes, code files, or logic affected. Please provide the diff content for a more detailed and accurate changelog entry.

## v0.5.15 (2026-07-14)

## v0.5.13 (2026-05-01)

### 🛠️ Improvements
- [commits] Enhanced skill documentation and added Obsidian base example


## v0.5.2 (2026-04-27)

Based on the commit messages provided, here is the changelog entry:

### ✨ Features
- [commits] Added claude plugin command functionality
- [commits] Added install/uninstall capability

### 🐛 Bug Fixes
- [commits] Fixed installer implementation
- [commits] Corrected install script location

### 🛠️ Improvements
- [commits] Removed Python dependency
- [commits] Updated documentation (readme)
- [commits] Added install link functionality

**Note: This changelog is based solely on commit messages as no code diffs were provided. For more detailed and accurate release notes, code diffs would be needed to understand the actual implementation details.**

## v0.5.0 (2026-04-27)

I can see the commit message indicates an installation script was added and documentation was updated, but no code diffs were provided in your input. 

Based solely on the commit information available:

### ✨ Features
- [commits] Add installation script
- [commits] Update documentation

**Note**: Without the actual code diffs, I cannot provide more specific details about what the installation script does, which files were modified, or what documentation changes were made. Please provide the code diffs for a more detailed and accurate changelog.
