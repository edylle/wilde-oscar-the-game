#!/usr/bin/env bash
# PreToolUse hook (Bash): before any `gh pr create`, run `npm run check` and block the PR if it fails.
# Exit 2 blocks the tool call and shows stderr to Claude.
set -u
cmd=$(jq -r '.tool_input.command // ""')
case "$cmd" in
  *"gh pr create"*) ;;
  *) exit 0 ;;
esac
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
cd "$root" || exit 0
if [ ! -f package.json ]; then
  exit 0 # no code project yet: nothing to check
fi

# Skip the check when the branch only touches Markdown files (compared with main): their text can't break anything
# `npm run check` covers. Any other file, or an empty diff, still runs it.
base=$(git merge-base HEAD origin/main 2>/dev/null || git merge-base HEAD main 2>/dev/null || true)
if [ -n "$base" ]; then
  changes=$(git diff --name-only "$base" HEAD)
  if [ -n "$changes" ] && ! printf '%s\n' "$changes" | grep -qvE '\.md$'; then
    exit 0
  fi
fi
if ! out=$(npm run check 2>&1); then
  {
    echo "PR blocked: \`npm run check\` failed. Fix it, then open the PR again."
    echo "SonarQube rules run in \`npm run lint\` (eslint-plugin-sonarjs); clear those too."
    echo "--- last lines of the output ---"
    printf '%s\n' "$out" | tail -n 60
  } >&2
  exit 2
fi
exit 0
