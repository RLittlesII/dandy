#!/bin/sh
# Rebuild the graphify knowledge graph in the background after a commit or a
# branch switch. Code files only (AST), no LLM calls. Mirrors the guards of
# `graphify hook install` without its machine-specific interpreter paths.
#
#   sh .husky/scripts/graphify-rebuild.sh post-commit
#   sh .husky/scripts/graphify-rebuild.sh post-checkout <prev> <new> <branch-flag>
#
# Opt out with GRAPHIFY_SKIP_HOOK=1. Log: ~/.cache/graphify-rebuild.log

hook="$1"
shift

[ "${GRAPHIFY_SKIP_HOOK:-0}" = "1" ] && exit 0
command -v graphify >/dev/null 2>&1 || exit 0

git_dir=$(git rev-parse --git-dir 2>/dev/null) || exit 0
for marker in rebase-merge rebase-apply MERGE_HEAD CHERRY_PICK_HEAD; do
  [ -e "$git_dir/$marker" ] && exit 0
done

out="${GRAPHIFY_OUT:-graphify-out}"
out="${out%/}"

case "$hook" in
  post-commit)
    changed=$(git diff --name-only HEAD~1 HEAD 2>/dev/null || git diff --name-only HEAD 2>/dev/null)
    # Skip when nothing but graph output changed, to avoid a rebuild loop.
    printf '%s\n' "$changed" | grep -v -e '^$' -e "^$out/" >/dev/null || exit 0
    ;;
  post-checkout)
    # $1 previous HEAD, $2 new HEAD, $3 1 on a branch switch.
    [ "$3" = "1" ] || exit 0
    [ "$1" = "$2" ] && exit 0
    [ -d "$out" ] || exit 0
    ;;
  *)
    exit 0
    ;;
esac

log="${HOME}/.cache/graphify-rebuild.log"
mkdir -p "$(dirname "$log")"
echo "[graphify] $hook: rebuilding graph in the background (log: $log)"
PYTHONHASHSEED=0 nohup graphify update . >>"$log" 2>&1 &
exit 0
