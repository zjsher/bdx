#!/usr/bin/env bash
# Package invariants for the bdx Beads skill pack.
set -euo pipefail

ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$ROOT"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

for manifest in \
  .claude-plugin/plugin.json \
  .codex-plugin/plugin.json \
  .claude-plugin/marketplace.json \
  .agents/plugins/marketplace.json; do
  jq -e . "$manifest" >/dev/null || fail "invalid JSON: $manifest"
done

CLAUDE_VERSION=$(jq -r .version .claude-plugin/plugin.json)
CODEX_VERSION=$(jq -r .version .codex-plugin/plugin.json)
[ "$CLAUDE_VERSION" = "$CODEX_VERSION" ] || \
  fail "plugin versions differ: Claude=$CLAUDE_VERSION Codex=$CODEX_VERSION"

EXPECTED_SKILLS='build-loop
care
persona
plan
quality-audit
reconcile
skeleton
slice
slice-loop
slice-review
triage'

ACTUAL_SKILLS=$(find skills -mindepth 1 -maxdepth 1 -type d \
  -exec test -f '{}/SKILL.md' ';' -print | sed 's#^skills/##' | sort)
[ "$ACTUAL_SKILLS" = "$EXPECTED_SKILLS" ] || {
  echo "Expected skills:" >&2
  echo "$EXPECTED_SKILLS" >&2
  echo "Actual skills:" >&2
  echo "$ACTUAL_SKILLS" >&2
  fail "skill surface drifted"
}

for skill_file in skills/*/SKILL.md; do
  name=$(basename "$(dirname "$skill_file")")
  frontmatter=$(awk 'NR == 1 { next } /^---$/ { exit } { print }' "$skill_file")
  printf '%s\n' "$frontmatter" | grep -q "^name: $name\$" || \
    fail "frontmatter name does not match directory: $skill_file"
  printf '%s\n' "$frontmatter" | grep -q '^description:' || \
    fail "missing description: $skill_file"
done

# The pack is skills on top of plain Beads: no vault, no helper scripts,
# no hooks, and no references to the retired lifecycle skills.
[ ! -e hooks ] || fail "hooks/ must not exist"
[ ! -e scripts ] || fail "scripts/ must not exist"
if grep -rnE 'AGENT_HOME|bdx-(resolve|plan|sync|note|ensure|validate|session)|\bbdc\b|manifest\.md|bdx:(attach|check|dump|summarize|scope|close|manifest|label)\b|Opt-in BDX' \
  skills README.md; then
  fail "retired Markdown-lifecycle reference found"
fi

echo "plugin tests passed"
