#!/usr/bin/env bash
# PostToolUse hook (Edit|Write): lint the file Claude just changed with ESLint, which includes eslint-plugin-sonarjs
# (the SonarQube rules), so issues show up while coding instead of only at `npm run check`.
# Exit 2 sends the problems back to Claude to fix; the edit itself stays.
set -u
file=$(jq -r '.tool_response.filePath // .tool_input.file_path // ""')
case "$file" in
  *.ts | *.js | *.mts | *.mjs) ;;
  *) exit 0 ;;
esac
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
case "$file" in
  "$root"/*) ;;
  *) exit 0 ;; # outside the repo (scratchpad etc.)
esac
[ -f "$file" ] || exit 0
cd "$root" || exit 0
[ -f package.json ] || exit 0 # no code project yet: nothing to lint with
if ! out=$(npx --no-install eslint --no-warn-ignored --max-warnings 0 "$file" 2>&1); then
  {
    echo "ESLint / SonarJS problems in ${file#"$root"/} (fix them now; npm run lint blocks the PR otherwise):"
    printf '%s\n' "$out" | tail -n 40
  } >&2
  exit 2
fi
exit 0
