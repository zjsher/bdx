# bdx

Skills for coding agents that track work in [Beads](https://github.com/gastownhall/beads) (`bd`). The Beads issue is the whole record. bdx adds the planning, building, and review habits on top.

## Install

Install `bd` first, then run `bd init` in each repository.

```bash
# Claude Code
claude plugin marketplace add zeejers/bdx && claude plugin install bdx@bdx-marketplace

# Codex
codex plugin marketplace add zeejers/bdx && codex plugin add bdx@bdx-marketplace
```

Claude Code: add `"Bash(bd:*)"` to `permissions.allow` in `~/.claude/settings.json` so `bd` runs without a prompt each time.

## How work is recorded

- **One issue is the record.** The description holds the goal and context. Design holds the approach, the existing code it builds on, and what stays unchanged. Acceptance says how we know it's done. Notes hold decisions and progress.
- **Phases are child issues.** Multi-step work is an epic with one child per phase, ordered with `bd dep add`. `bd ready` shows the next phase, and closing a child marks it done.
- **Comments carry the story.** Post mid-flight findings with `bd comment`. When work is finished, post a closing comment saying what shipped and how it was verified, then run `bd close --reason`.
- **Resuming is `bd show <id>`.** The issue and its comments are the whole handoff.

## Skills (`/bdx:<name>`)

**Shape the queue**

- `plan` creates an epic with its fields filled in and one child issue per phase. Given an existing issue, it fills that issue in.
- `triage` sorts incoming issues: each one is merged into existing work or planned on its own. It never starts implementation.
- `reconcile` checks open issues against the code and closes the phases the code shows are finished, with evidence.

**Build**

- `build-loop` is the default way to implement a phase. It locks the behavior and proof, builds in one context with a tight check after each step, then runs one fresh review at the end.
- `skeleton` builds the thinnest end-to-end path that runs, with no tracking. Use it for spikes, prototypes, and demos.
- `slice` builds one verified increment per call, starting with a walking skeleton, then stops.
- `slice-review` reviews one slice in one round. Only reproduced findings block, and an empty list is a pass.
- `slice-loop` runs slice and slice-review on its own until a goal is met. Use it when every increment needs independent evidence.

**Review**

- `quality-audit` adversarially reviews recent changes for security, performance, and maintainability, using fresh reviewers.
- `care` loads a checklist of common failure modes to look for before you build or review.
- `persona` reviews a target in a saved voice from `~/.agents/personas/`. See [`examples/personas`](./examples/personas).

A typical feature runs `plan`, then `build-loop` once per phase, then `quality-audit`.

## Development

```bash
claude --plugin-dir ~/src/github.com/bdx   # load the local checkout
make test                                   # package checks
make patch                                  # bump version + changelog
```
