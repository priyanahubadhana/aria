#!/usr/bin/env bash
# Rebuilds ARIA's environment on an empty computer (rule I06 of the my-workflow rule book).
# Safe to run again: each step checks first and changes only what is missing.
# Usage, from anywhere inside the repository:   bash scripts/setup.sh
# MY_WORKFLOW_REF picks the plugin version (branch, tag or commit); default: main.
set -euo pipefail

root="$(git rev-parse --show-toplevel)"
cd "$root"
ref="${MY_WORKFLOW_REF:-main}"
prettier_version="3.8.1" # the same version as the plugin's own CI

step() { printf '\n== %s\n' "$1"; }
fail() {
  printf 'SETUP FAILED: %s\n' "$1" >&2
  exit 1
}

step "1. Tools"
command -v git >/dev/null || fail "git is missing"
command -v node >/dev/null || fail "node is missing (need 22 or newer)"
command -v npx >/dev/null || fail "npx is missing (it comes with node)"
node_major="$(node -p 'process.versions.node.split(".")[0]')"
[ "$node_major" -ge 22 ] || fail "node $(node --version) is too old (need 22 or newer)"
echo "git:  $(git --version)"
echo "node: $(node --version)"

step "2. The my-workflow plugin (local copy for the guard replay and the attack test)"
if [ -d .my-workflow/.git ]; then
  git -C .my-workflow fetch -q --depth 1 origin "$ref"
  git -C .my-workflow checkout -q --detach FETCH_HEAD
  echo "updated .my-workflow"
else
  git clone -q --depth 1 https://github.com/priyanahubadhana/my-workflow .my-workflow
  if [ "$ref" != "main" ]; then
    git -C .my-workflow fetch -q --depth 1 origin "$ref"
    git -C .my-workflow checkout -q --detach FETCH_HEAD
  fi
  echo "cloned .my-workflow"
fi
echo "plugin commit:  $(git -C .my-workflow rev-parse --short HEAD)"
echo "plugin version: $(node -p 'require("./.my-workflow/.claude-plugin/plugin.json").version')"

step "3. Project settings install the plugin (rules F02, I08)"
node -e '
const s = require("./.claude/settings.json")
const t = require("./.my-workflow/templates/project-settings.json")
if (s.enabledPlugins?.["my-workflow@my-workflow"] !== true) throw new Error("plugin not enabled in .claude/settings.json")
for (const list of ["deny", "ask"]) {
  const missing = (t.permissions[list] || []).filter((r) => !(s.permissions?.[list] || []).includes(r))
  if (missing.length) throw new Error(`${list} list misses template entries: ${missing.join(", ")}`)
  console.log(`${list}: ${s.permissions[list].length} entries, every template entry present`)
}
console.log("plugin enabled: my-workflow@my-workflow")
'

step "4. Format check tool (rule F14)"
echo "prettier: $(npx --yes "prettier@${prettier_version}" --version)"

step "Done"
echo "Setup OK. Useful next commands:"
echo "  node .my-workflow/scripts/sandbox/attack-hooks.mjs          # attack test (rule G09)"
echo "  node .my-workflow/scripts/replay-guards.mjs origin/main HEAD # guard replay (rule G10)"
echo "  npx prettier@${prettier_version} --check --ignore-unknown <changed files>  # rule F14"
