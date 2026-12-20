We work in git worktrees, several at once. A worktree should never start, or keep working, from a stale main.

I want every worktree branch to catch up to the latest `origin/main` before work starts and again before it is
pushed or a pull request is opened.

- Fetch first, then compare the worktree branch to `origin/main`.
- If the branch is behind and has no commits of its own, fast-forward it onto `origin/main`.
- If the branch has its own commits, rebase them onto `origin/main` so history stays linear. No merge commits from main.
- If the rebase hits a conflict, stop and tell me. Do not resolve spec conflicts by guessing.
- Never touch uncommitted work: commit it first (temporary WIP commit is fine), never a bare `git stash`, the stash is shared across worktrees.
- After a rebase of an already-pushed branch, push with `--force-with-lease`, never plain `--force`.

Put the rule where agents will actually read it, so both Claude and Codex follow it.
